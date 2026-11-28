-- ============================================================
-- Quiz : note sur 20 (points obtenus / total × 20, arrondie au dixième).
-- À coller dans Supabase → SQL Editor → Run. Réexécutable sans risque.
-- ============================================================
create or replace function public.qz_note(p_score numeric) returns numeric
language sql stable security definer set search_path = public as $$
  select case when coalesce(sum(points), 0) > 0
              then round(coalesce(p_score, 0) * 20 / sum(points), 1) else 0 end
  from qz_questions;
$$;

create or replace function public.qz_sync_qcm() returns void
language plpgsql security definer set search_path = public as $$
begin
  if to_regclass('public.mf_joueurs') is null then return; end if;
  update mf_joueurs j set points_qcm = coalesce((
    select qz_note(p.score) from qz_participations p, qz_config c
    where p.joueur_id = j.id and c.id = 1 and p.fin is not null
      and (not c.controle_requis or p.controle is not null)), 0)
  where j.id in (select joueur_id from qz_participations where joueur_id is not null);
end $$;

create or replace function public.qz_etat(p_jeton uuid) returns jsonb
language plpgsql stable security definer set search_path = public as $$
declare p qz_participations; c qz_config; v boolean;
begin
  select * into p from qz_participations where jeton = p_jeton;
  if not found then return null; end if;
  select * into c from qz_config where id = 1;
  -- Résultat visible : quiz envoyé et, si le contrôle est demandé, copie validée.
  v := p.fin is not null and (not c.controle_requis or p.controle is not null);
  return jsonb_build_object(
    'prenom', p.prenom, 'termine', p.fin is not null,
    'reponses', coalesce((select jsonb_object_agg(r.question_id::text, r.reponse)
                          from qz_reponses r where r.participation_id = p.id), '{}'::jsonb),
    'en_attente', p.fin is not null and not v,
    'correction_visible', v and c.correction_visible,
    'score_visible', v and c.score_visible,
    'score', case when v and c.score_visible then p.score end,
    'note', case when v and c.score_visible then qz_note(p.score) end,
    'score_max', case when v and c.score_visible then (select coalesce(sum(points), 0) from qz_questions) end,
    'correction', case when v and c.correction_visible then qz_correction(p.id) end
  );
end $$;

-- Les points QCM des joueurs reliés passent à la note sur 20.
select qz_sync_qcm();

select (select sum(points) from qz_questions) as total_points, qz_note(43) as note_pour_43_points;
