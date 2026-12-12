-- Nombre d'abonnés Instagram des Miss 2027 (page Recrues et fiche).
-- Relevé du 12/12/2026 sur les pages publiques (au-delà de 10 000,
-- Instagram arrondit au millier) ; Champagne-Ardenne : relevé du
-- 25/10/2026 (profil inaccessible le 12/12). À exécuter dans Supabase → SQL Editor, après
-- candidates-2027.sql.

alter table public.mf_candidates add column if not exists followers int;

update public.mf_candidates set instagram = 'may_haoues' where region = 'Côte d''Azur';

update public.mf_candidates c
  set followers = v.n
  from (values
    ('Alsace', 11000),
    ('Aquitaine', 13000),
    ('Auvergne', 12000),
    ('Bourgogne', 9082),
    ('Bretagne', 11000),
    ('Centre-Val de Loire', 11000),
    ('Champagne-Ardenne', 5499),
    ('Corse', 5649),
    ('Côte d''Azur', 13000),
    ('Franche-Comté', 12000),
    ('Guadeloupe', 10000),
    ('Guyane', 5470),
    ('Île-de-France', 37000),
    ('Languedoc', 19000),
    ('Limousin', 3752),
    ('Lorraine', 13000),
    ('Martinique', 8406),
    ('Mayotte', 5501),
    ('Midi-Pyrénées', 28000),
    ('Nord-Pas-de-Calais', 15000),
    ('Normandie', 17000),
    ('Nouvelle-Calédonie', 9976),
    ('Pays de la Loire', 14000),
    ('Picardie', 7976),
    ('Poitou-Charentes', 8148),
    ('Provence', 17000),
    ('Réunion', 17000),
    ('Rhône-Alpes', 15000),
    ('Roussillon', 6541),
    ('Saint-Martin et Saint-Barthélemy', 4748),
    ('Tahiti', 13000)
  ) as v(region, n)
  where c.region = v.region;
