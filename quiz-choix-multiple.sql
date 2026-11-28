-- Choix multiple : à coller dans Supabase → SQL Editor → Run.
alter table public.qz_questions drop constraint if exists qz_questions_type_check;
alter table public.qz_questions add constraint qz_questions_type_check check (type in ('qcm', 'multi', 'libre'));

create or replace function public.qz_eval(q public.qz_questions, rep text) returns boolean
language plpgsql stable set search_path = public as $$
begin
  if public.qz_norm(rep) = '' then return false; end if;
  if q.type = 'qcm' then
    return (q.bonne_option is not null
            and public.qz_norm(rep) = public.qz_norm(q.options[q.bonne_option + 1]))
      or exists (select 1 from unnest(q.acceptees) x where public.qz_norm(x) = public.qz_norm(rep));
  end if;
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
    where public.qz_match(rep, x)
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

-- Les deux questions à plusieurs bonnes réponses deviennent des choix multiples.
update qz_questions set type = 'multi', bonne_option = null,
  enonce = 'Dans quels pays s’est déroulée la Coupe du monde de football 2026 ?',
  acceptees = array['États-Unis', 'Canada', 'Mexique']
where enonce like 'Dans lequel de ces pays s''est déroulée la Coupe du monde%';
update qz_questions set type = 'multi', bonne_option = null,
  enonce = 'Qui a été sacrée Miss France au Futuroscope ?',
  acceptees = array['Rachel Legrain-Trapani', 'Patricia Spehar', 'Angélique Angarni-Filopon']
where enonce like 'Laquelle de ces Miss France a été sacrée au Futuroscope%';
select qz_recalc_question(id) from qz_questions where type = 'multi';

select count(*) filter (where type = 'multi') as choix_multiples, count(*) as questions from qz_questions;
