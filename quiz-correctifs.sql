-- ============================================================
-- Quiz : choix multiple + réponse exacte + corrections des questions
-- Miss France 2027. À coller dans Supabase → SQL Editor → Run.
-- Réexécutable sans risque. Les réponses déjà données sont conservées
-- et recorrigées.
-- ============================================================
alter table public.qz_questions add column if not exists exacte boolean not null default false;
alter table public.qz_questions drop constraint if exists qz_questions_type_check;
alter table public.qz_questions add constraint qz_questions_type_check check (type in ('qcm', 'multi', 'libre'));

create or replace function public.qz_eval(q public.qz_questions, rep text) returns boolean
language plpgsql stable set search_path = public as $$
begin
  if public.qz_norm(rep) = '' then return false; end if;
  -- QCM : la bonne option, ou une autre option déclarée juste elle aussi
  -- (rangée dans « acceptees » quand plusieurs options sont bonnes).
  if q.type = 'qcm' then
    return (q.bonne_option is not null
            and public.qz_norm(rep) = public.qz_norm(q.options[q.bonne_option + 1]))
      or exists (select 1 from unnest(q.acceptees) x where public.qz_norm(x) = public.qz_norm(rep));
  end if;
  -- Choix multiple : réponse = options cochées séparées par « | », juste
  -- seulement si c'est exactement l'ensemble des bonnes options.
  if q.type = 'multi' then
    return (select coalesce(array_agg(distinct public.qz_norm(x) order by public.qz_norm(x)), '{}')
            from unnest(string_to_array(rep, '|')) x where public.qz_norm(x) <> '')
         = (select coalesce(array_agg(distinct public.qz_norm(x) order by public.qz_norm(x)), '{}')
            from unnest(q.acceptees) x where public.qz_norm(x) <> '')
      and cardinality(q.acceptees) > 0;
  end if;
  return exists (
    select 1 from unnest(q.acceptees || coalesce((select array_agg(v.reponse) from qz_validations v
                                                  where v.question_id = q.id and v.accepte), '{}')) x
    where case when q.exacte
               then public.qz_norm(rep) = public.qz_norm(x)
                 or replace(public.qz_norm(rep), ' ', '') = replace(public.qz_norm(x), ' ', '')
               else public.qz_match(rep, x) end
  );
end $$;

create or replace function public.qz_infos() returns jsonb
language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'titre', c.titre, 'intro', c.intro, 'ouvert', c.ouvert,
    'email_obligatoire', c.email_obligatoire,
    'themes', coalesce((
      select jsonb_agg(jsonb_build_object(
        'id', t.id, 'titre', t.titre, 'intro', t.intro,
        'questions', coalesce((
          select jsonb_agg(jsonb_build_object(
            'id', q.id, 'type', q.type, 'enonce', q.enonce,
            'options', case when q.type <> 'libre' then to_jsonb(q.options) else '[]'::jsonb end,
            'points', q.points) order by q.ordre, q.id)
          from qz_questions q where q.theme_id = t.id), '[]'::jsonb)
      ) order by t.ordre, t.id)
      from qz_themes t where exists (select 1 from qz_questions q where q.theme_id = t.id)), '[]'::jsonb)
  ) from qz_config c where c.id = 1;
$$;

create or replace function public.qz_correction(p_pid bigint) returns jsonb
language sql stable security definer set search_path = public as $$
  select coalesce(jsonb_agg(jsonb_build_object(
    'id', q.id, 'theme', t.titre, 'type', q.type, 'enonce', q.enonce,
    'reponse', coalesce(r.reponse, ''),
    'correct', coalesce(r.force, r.auto_correct, false),
    'points', q.points,
    'obtenus', case when coalesce(r.force, r.auto_correct, false) then q.points else 0 end,
    'bonne', case when q.type = 'qcm'
                  then concat_ws(' / ', q.options[q.bonne_option + 1], nullif(array_to_string(q.acceptees, ' / '), ''))
                  when q.type = 'multi' then array_to_string(q.acceptees, ' + ')
                  else q.acceptees[1] end
  ) order by t.ordre, t.id, q.ordre, q.id), '[]'::jsonb)
  from qz_questions q join qz_themes t on t.id = q.theme_id
  left join qz_reponses r on r.question_id = q.id and r.participation_id = p_pid;
$$;

create or replace function public.qz_admin_donnees(p_jeton uuid) returns jsonb
language plpgsql security definer set search_path = public as $$
begin
  perform qz_admin_ok(p_jeton);
  return jsonb_build_object(
    'config', (select jsonb_build_object('titre', titre, 'intro', intro, 'ouvert', ouvert,
                 'email_obligatoire', email_obligatoire, 'correction_visible', correction_visible, 'score_visible', score_visible,
                 'controle_requis', controle_requis)
               from qz_config where id = 1),
    'themes', coalesce((select jsonb_agg(jsonb_build_object('id', id, 'titre', titre, 'intro', intro)
               order by ordre, id) from qz_themes), '[]'::jsonb),
    'questions', coalesce((select jsonb_agg(jsonb_build_object(
                 'id', q.id, 'theme_id', q.theme_id, 'type', q.type, 'enonce', q.enonce,
                 'options', to_jsonb(q.options), 'bonne_option', q.bonne_option,
                 'acceptees', to_jsonb(q.acceptees), 'points', q.points, 'exacte', q.exacte,
                 'validees', coalesce((select jsonb_agg(v.reponse order by v.id) from qz_validations v
                                       where v.question_id = q.id and v.accepte), '[]'::jsonb))
               order by t.ordre, t.id, q.ordre, q.id)
               from qz_questions q join qz_themes t on t.id = q.theme_id), '[]'::jsonb),
    'participations', coalesce((select jsonb_agg(jsonb_build_object(
                 'id', p.id, 'prenom', p.prenom, 'email', p.email, 'debut', p.debut, 'fin', p.fin, 'controle', p.controle, 'joueur_id', p.joueur_id,
                 'score', p.score,
                 'reponses', coalesce((select jsonb_object_agg(r.question_id::text, jsonb_build_object(
                     'r', r.reponse, 'auto', r.auto_correct, 'force', r.force,
                     'ok', coalesce(r.force, r.auto_correct)))
                   from qz_reponses r where r.participation_id = p.id), '{}'::jsonb))
               order by p.score desc, p.fin nulls last, p.id)
               from qz_participations p), '[]'::jsonb),
    -- Réponses libres refusées par la correction automatique, regroupées.
    'a_valider', coalesce((select jsonb_agg(g order by g->>'ordre_q', (g->>'nb')::int desc) from (
                 select jsonb_build_object(
                   'question_id', q.id, 'ordre_q', lpad(t.ordre::text, 6, '0') || lpad(t.id::text, 9, '0') || lpad(q.ordre::text, 6, '0') || lpad(q.id::text, 9, '0'),
                   'norm', qz_norm(r.reponse),
                   'reponse', mode() within group (order by r.reponse),
                   'variantes', jsonb_agg(distinct r.reponse),
                   'nb', count(*),
                   'joueurs', jsonb_agg(p.prenom order by p.prenom)) g
                 from qz_reponses r
                 join qz_questions q on q.id = r.question_id and q.type = 'libre'
                 join qz_themes t on t.id = q.theme_id
                 join qz_participations p on p.id = r.participation_id
                 where not r.auto_correct and r.force is null and qz_norm(r.reponse) <> ''
                   and not exists (select 1 from qz_validations v
                                   where v.question_id = q.id and v.norm = qz_norm(r.reponse))
                 group by q.id, t.ordre, t.id, q.ordre, qz_norm(r.reponse)) s), '[]'::jsonb),
    'joueurs_appli', case when to_regclass('public.mf_joueurs') is null then '[]'::jsonb else
                 (select coalesce(jsonb_agg(jsonb_build_object('id', id, 'nom', nom_affiche) order by nom_affiche), '[]'::jsonb)
                  from mf_joueurs) end,
    'decisions', coalesce((select jsonb_agg(jsonb_build_object(
                 'id', v.id, 'question_id', v.question_id, 'reponse', v.reponse,
                 'accepte', v.accepte, 'date', v.date) order by v.date desc)
               from qz_validations v), '[]'::jsonb)
  );
end $$;

create or replace function public.qz_admin_importer(p_jeton uuid, p_themes jsonb, p_remplacer boolean, p_intro text)
returns jsonb language plpgsql security definer set search_path = public as $$
declare th jsonb; qu jsonb; v_tid bigint; v_ordre int; v_n int := 0; v_t int := 0;
begin
  perform qz_admin_ok(p_jeton);
  if p_remplacer then
    delete from qz_themes where true;
  end if;
  if p_intro is not null and btrim(p_intro) <> '' then
    update qz_config set intro = p_intro where id = 1;
  end if;
  for th in select value from jsonb_array_elements(coalesce(p_themes, '[]'::jsonb)) loop
    select id into v_tid from qz_themes where titre = btrim(th->>'titre') order by id limit 1;
    if v_tid is null then
      insert into qz_themes (titre, intro, ordre)
      values (btrim(th->>'titre'), coalesce(th->>'intro', ''), (select coalesce(max(ordre), 0) + 1 from qz_themes))
      returning id into v_tid;
      v_t := v_t + 1;
    elsif coalesce(th->>'intro', '') <> '' then
      update qz_themes set intro = th->>'intro' where id = v_tid;
    end if;
    select coalesce(max(ordre), 0) into v_ordre from qz_questions where theme_id = v_tid;
    for qu in select value from jsonb_array_elements(coalesce(th->'questions', '[]'::jsonb)) loop
      v_ordre := v_ordre + 1;
      insert into qz_questions (theme_id, ordre, type, enonce, options, bonne_option, acceptees, points, exacte)
      values (v_tid, v_ordre, qu->>'type', qu->>'enonce',
              coalesce(array(select jsonb_array_elements_text(qu->'options')), '{}'),
              (qu->>'bonne_option')::int,
              coalesce(array(select jsonb_array_elements_text(qu->'acceptees')), '{}'),
              coalesce((qu->>'points')::numeric, 1),
              coalesce((qu->>'exacte')::boolean, false));
      v_n := v_n + 1;
    end loop;
    v_tid := null;
  end loop;
  perform qz_recalc_scores();
  return jsonb_build_object('themes', v_t, 'questions', v_n);
end $$;

create or replace function public.qz_admin_maj_question(p_jeton uuid, p_id bigint, p jsonb)
returns void language plpgsql security definer set search_path = public as $$
begin
  perform qz_admin_ok(p_jeton);
  update qz_questions set
    enonce = coalesce(nullif(btrim(p->>'enonce'), ''), enonce),
    options = coalesce(array(select jsonb_array_elements_text(p->'options')), options),
    bonne_option = case when p ? 'bonne_option' then (p->>'bonne_option')::int else bonne_option end,
    acceptees = coalesce(array(select jsonb_array_elements_text(p->'acceptees')), acceptees),
    points = coalesce((p->>'points')::numeric, points),
    exacte = coalesce((p->>'exacte')::boolean, exacte)
  where id = p_id;
  perform qz_recalc_question(p_id);
end $$;

-- Les deux questions à plusieurs bonnes réponses deviennent des choix multiples.
update qz_questions set type = 'multi', bonne_option = null,
  enonce = 'Dans quels pays s’est déroulée la Coupe du monde de football 2026 ?',
  acceptees = array['États-Unis', 'Canada', 'Mexique']
where enonce like 'Dans lequel de ces pays s''est déroulée la Coupe du monde%';
update qz_questions set type = 'multi', bonne_option = null,
  enonce = 'Qui a été sacrée Miss France au Futuroscope ?',
  acceptees = array['Rachel Legrain-Trapani', 'Patricia Spehar', 'Angélique Angarni-Filopon']
where enonce like 'Laquelle de ces Miss France a été sacrée au Futuroscope%';

-- Bonus réécrits, variantes ajoutées, trous d'anglais en réponse exacte.
update qz_questions set enonce = 'BONUS : À quelle date célèbre-t-on la fête nationale aux États-Unis ?',
  acceptees = array['4 juillet', 'le 4 juillet', '04 juillet', 'le 04 juillet', '4/07', '04/07', '4 juillet 1776', 'July 4th', '4th of July', 'July 4', 'Independence Day'],
  exacte = false
where enonce = 'BONUS : À quelle date célèbre-t-on la fête nationale aux États-Unis ?';
update qz_questions set enonce = 'BONUS : Quel pays a remporté la Coupe du monde de football 2026 ?',
  acceptees = array['Espagne', 'l''Espagne', 'la Roja'],
  exacte = false
where enonce = 'BONUS : Quel pays l’a remportée ?';
update qz_questions set enonce = 'BONUS : Dans quelle discipline artistique Frida Kahlo s''est-elle principalement illustrée ?',
  acceptees = array['La peinture', 'peinture', 'peintre', 'en peinture', 'les autoportraits'],
  exacte = false
where enonce = 'BONUS : Dans quelle discipline artistique s’est-elle principalement illustrée ?';
update qz_questions set enonce = 'BONUS : Quel écrivain est l''auteur des Misérables ?',
  acceptees = array['Victor Hugo', 'Hugo'],
  exacte = false
where enonce = 'BONUS : Quel écrivain est l’auteur de ce roman ?';
update qz_questions set enonce = 'BONUS : Quelle reine est associée à la Révolution française ?',
  acceptees = array['Marie-Antoinette', 'Marie Antoinette', 'Marie-Antoinette d''Autriche', 'la reine Marie-Antoinette'],
  exacte = false
where enonce = 'BONUS : et la reine?';
update qz_questions set enonce = 'BONUS : Quel ingénieur a donné son nom au monument inauguré pour l''Exposition universelle de 1889 ?',
  acceptees = array['Gustave Eiffel', 'Eiffel', 'Monsieur Eiffel'],
  exacte = false
where enonce = 'BONUS : Quel est le nom de l’ingénieur qui a donné son nom à ce monument ?';
update qz_questions set enonce = 'BONUS : En quelle année a commencé le grand conflit mondial qui a pris fin en 1918 ?',
  acceptees = array['1914', 'en 1914'],
  exacte = false
where enonce = 'BONUS : Et en quelle année a-t-il commencé ?';
update qz_questions set enonce = 'BONUS : Dans quel océan se trouve Tahiti ?',
  acceptees = array['Pacifique', 'océan Pacifique', 'l''océan Pacifique', 'le Pacifique', 'dans le Pacifique', 'dans l''océan Pacifique', 'Pacifique Sud', 'le Pacifique Sud', 'Pacific'],
  exacte = false
where enonce = 'BONUS : Dans quel océan se trouve Tahiti ?';
update qz_questions set enonce = 'BONUS : La première Miss France élue en direct à la télévision a été sacrée Miss France de quelle année ?',
  acceptees = array['1987', 'en 1987', 'Miss France 1987'],
  exacte = false
where enonce = 'BONUS : Cette miss a été sacrée Miss France de quelle année ?';
update qz_questions set enonce = 'Gap (1) : When Emma turned eighteen, she ___ (to decide) to spend a month in Ireland.',
  acceptees = array['decided'],
  exacte = true
where enonce = 'Gap (1) : When Emma turned eighteen, she ___ (to decide) to spend a month in Ireland.';
update qz_questions set enonce = 'Gap (2) : She ___ (never / to fly) on her own before.',
  acceptees = array['had never flown', 'had not flown', 'hadn''t flown', 'hadn''t ever flown', 'had never ever flown'],
  exacte = true
where enonce = 'Gap (2) : She ___ (never / to fly) on her own before.';
update qz_questions set enonce = 'Gap (3) : At first, everyday conversations ___ (to be) difficult.',
  acceptees = array['were'],
  exacte = true
where enonce = 'Gap (3) : At first, everyday conversations ___ (to be) difficult.';
update qz_questions set enonce = 'Gap (4) : …even though she had studied the language ___ she was twelve.',
  acceptees = array['since'],
  exacte = true
where enonce = 'Gap (4) : …even though she had studied the language ___ she was twelve.';
update qz_questions set enonce = 'Gap (5) : One afternoon, while she ___ (to walk) through a small town, she got lost.',
  acceptees = array['was walking', 'walked'],
  exacte = true
where enonce = 'Gap (5) : One afternoon, while she ___ (to walk) through a small town, she got lost.';
update qz_questions set enonce = 'Gap (6) : There, Emma ___ (to meet) people from several countries.',
  acceptees = array['met'],
  exacte = true
where enonce = 'Gap (6) : There, Emma ___ (to meet) people from several countries.';
update qz_questions set enonce = 'Gap (7) : By the end of the evening, she had made new ___ and felt much more confident.',
  acceptees = array['friends', 'acquaintances', 'contacts', 'connections', 'memories'],
  exacte = true
where enonce = 'Gap (7) : By the end of the evening, she had made new ___ and felt much more confident.';
update qz_questions set enonce = 'Gap (8) : …the best part of her ___ had not been the places she visited.',
  acceptees = array['trip', 'stay', 'journey', 'experience', 'holiday', 'adventure', 'visit'],
  exacte = true
where enonce = 'Gap (8) : …the best part of her ___ had not been the places she visited.';
update qz_questions set enonce = 'Un berger possède 17 moutons. Tous sauf 9 s''enfuient. Combien lui en reste-t-il ?',
  acceptees = array['9', 'neuf', '9 moutons', 'neuf moutons', 'il en reste 9', 'il lui en reste 9'],
  exacte = false
where enonce = 'Un berger possède 17 moutons. Tous sauf 9 s''enfuient. Combien lui en reste-t-il ?';
update qz_questions set enonce = 'Dans une voiture, il y a 2 pères, 2 fils, 1 grand-père et 1 petit-fils. Combien y a-t-il de personnes dans la voiture ?',
  acceptees = array['3', 'trois', '3 personnes', 'trois personnes', '3 hommes', 'trois hommes'],
  exacte = false
where enonce = 'Dans une voiture, il y a 2 pères, 2 fils, 1 grand-père et 1 petit-fils. Combien y a-t-il de personnes dans la voiture ?';
update qz_questions set enonce = '5 machines fabriquent 5 objets en 5 minutes. Combien faut-il de temps à 100 machines identiques pour fabriquer 100 objets ?',
  acceptees = array['5 minutes', 'cinq minutes', '5 min', '5', 'cinq', '5mn', '5 mn', 'toujours 5 minutes'],
  exacte = false
where enonce = '5 machines fabriquent 5 objets en 5 minutes. Combien faut-il de temps à 100 machines identiques pour fabriquer 100 objets ?';
update qz_questions set enonce = 'Une horloge indique successivement 3 h 00, puis 4 h 20, puis 5 h 40. Quelle heure indiquera la suivante ?',
  acceptees = array['7 h', '7h', '7h00', '7 h 00', '7:00', '7 heures', 'sept heures', '19 h', '19h', '19h00', '19:00', '19 heures', '7'],
  exacte = false
where enonce = 'Une horloge indique successivement 3 h 00, puis 4 h 20, puis 5 h 40. Quelle heure indiquera la suivante ?';

-- Recorrection de toutes les réponses.
select count(*) from (select qz_recalc_question(id) from qz_questions) r;

select count(*) filter (where type = 'multi') as choix_multiples,
       count(*) filter (where exacte) as reponses_exactes,
       count(*) as questions from qz_questions;
