-- ============================================================
-- Photos officielles en maillot de bain (programme-tv.net, 23/11/2026)
-- en 2e et 3e photos de chaque Miss, juste après le portrait.
-- Tahiti : une seule photo en maillot (fournie à part).
-- Sans effet sur les pronostics. Réexécutable sans risque.
-- À coller dans Supabase → SQL Editor → Run.
-- ============================================================

update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/alsace-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/alsace-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/alsace-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/alsace-maillot-pied.jpg')
  where region = 'Alsace';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/aquitaine-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/aquitaine-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/aquitaine-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/aquitaine-maillot-pied.jpg')
  where region = 'Aquitaine';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/auvergne-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/auvergne-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/auvergne-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/auvergne-maillot-pied.jpg')
  where region = 'Auvergne';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/bourgogne-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/bourgogne-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/bourgogne-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/bourgogne-maillot-pied.jpg')
  where region = 'Bourgogne';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/bretagne-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/bretagne-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/bretagne-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/bretagne-maillot-pied.jpg')
  where region = 'Bretagne';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/centre-val-de-loire-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/centre-val-de-loire-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/centre-val-de-loire-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/centre-val-de-loire-maillot-pied.jpg')
  where region = 'Centre-Val de Loire';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/champagne-ardenne-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/champagne-ardenne-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/champagne-ardenne-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/champagne-ardenne-maillot-pied.jpg')
  where region = 'Champagne-Ardenne';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/corse-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/corse-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/corse-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/corse-maillot-pied.jpg')
  where region = 'Corse';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/cote-d-azur-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/cote-d-azur-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/cote-d-azur-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/cote-d-azur-maillot-pied.jpg')
  where region = 'Côte d''Azur';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/franche-comte-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/franche-comte-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/franche-comte-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/franche-comte-maillot-pied.jpg')
  where region = 'Franche-Comté';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/guadeloupe-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/guadeloupe-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/guadeloupe-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/guadeloupe-maillot-pied.jpg')
  where region = 'Guadeloupe';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/guyane-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/guyane-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/guyane-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/guyane-maillot-pied.jpg')
  where region = 'Guyane';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/ile-de-france-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/ile-de-france-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/ile-de-france-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/ile-de-france-maillot-pied.jpg')
  where region = 'Île-de-France';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/languedoc-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/languedoc-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/languedoc-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/languedoc-maillot-pied.jpg')
  where region = 'Languedoc';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/limousin-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/limousin-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/limousin-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/limousin-maillot-pied.jpg')
  where region = 'Limousin';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/lorraine-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/lorraine-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/lorraine-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/lorraine-maillot-pied.jpg')
  where region = 'Lorraine';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/martinique-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/martinique-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/martinique-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/martinique-maillot-pied.jpg')
  where region = 'Martinique';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/mayotte-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/mayotte-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/mayotte-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/mayotte-maillot-pied.jpg')
  where region = 'Mayotte';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/midi-pyrenees-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/midi-pyrenees-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/midi-pyrenees-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/midi-pyrenees-maillot-pied.jpg')
  where region = 'Midi-Pyrénées';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/nord-pas-de-calais-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/nord-pas-de-calais-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/nord-pas-de-calais-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/nord-pas-de-calais-maillot-pied.jpg')
  where region = 'Nord-Pas-de-Calais';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/normandie-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/normandie-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/normandie-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/normandie-maillot-pied.jpg')
  where region = 'Normandie';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/nouvelle-caledonie-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/nouvelle-caledonie-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/nouvelle-caledonie-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/nouvelle-caledonie-maillot-pied.jpg')
  where region = 'Nouvelle-Calédonie';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/pays-de-la-loire-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/pays-de-la-loire-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/pays-de-la-loire-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/pays-de-la-loire-maillot-pied.jpg')
  where region = 'Pays de la Loire';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/picardie-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/picardie-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/picardie-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/picardie-maillot-pied.jpg')
  where region = 'Picardie';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/poitou-charentes-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/poitou-charentes-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/poitou-charentes-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/poitou-charentes-maillot-pied.jpg')
  where region = 'Poitou-Charentes';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/provence-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/provence-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/provence-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/provence-maillot-pied.jpg')
  where region = 'Provence';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/reunion-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/reunion-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/reunion-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/reunion-maillot-pied.jpg')
  where region = 'Réunion';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/rhone-alpes-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/rhone-alpes-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/rhone-alpes-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/rhone-alpes-maillot-pied.jpg')
  where region = 'Rhône-Alpes';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/roussillon-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/roussillon-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/roussillon-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/roussillon-maillot-pied.jpg')
  where region = 'Roussillon';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/saint-martin-et-saint-barthelemy-maillot.jpg', 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/saint-martin-et-saint-barthelemy-maillot-pied.jpg']::text[] || array_remove(array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/saint-martin-et-saint-barthelemy-maillot.jpg'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/saint-martin-et-saint-barthelemy-maillot-pied.jpg')
  where region = 'Saint-Martin et Saint-Barthélemy';
update public.mf_candidates set
  photos = array['https://fidare.github.io/Appli-MF-2027-2/miss/candidates/tahiti-maillot.jpg']::text[] || array_remove(coalesce(photos, '{}'), 'https://fidare.github.io/Appli-MF-2027-2/miss/candidates/tahiti-maillot.jpg')
  where region = 'Tahiti';

select count(*) filter (where photos[1] like '%-maillot.jpg') as avec_maillot, count(*) as miss from public.mf_candidates;
