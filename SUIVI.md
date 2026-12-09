# Suivi du projet — Pronostics Miss France 2027

Dernière mise à jour : 29/07/2026

## État : ✅ appli complète, designée et fonctionnelle (données de test)

- Appli : https://fidare.github.io/Appli-MF-2027-2/miss/ (`site/miss/index.html`)
- Base : projet Supabase `vqzvwihmyzjnoqnqrtsv`, schéma créé via `miss-france.sql`
- Déploiement : automatique sur push de `site/**` vers `main` (`.github/workflows/pages.yml`)
- Données de test : casting complet 2026, 30 candidates avec photos
  voici.fr (`candidates-test.sql`)
- Design mobile-first « Avengers » : nuit spatiale rouge Marvel/bleu
  Captain America/or Iron Man, trame comics, Bebas Neue + Barlow
  (Google Fonts), bouclier en emblème, icônes SVG maison, dock de
  navigation flottant, portes blindées qui s'ouvrent après le PIN
  sur un emblème SVG qui se trace (anneau d'or, « A » rouge, éclat)
  (« Avengers, rassemblement ! »), interface de visée SVG façon
  casque d'Iron Man en relief sur la photo de la fiche (`hudFiche`,
  cyan / violet finaliste / or Miss France), effets canvas en lumière additive (`fxRepulseur` sur
  les votes et dévoilements, `fxPortail` Doctor Strange sur un essai,
  `fxImpact` onde de choc dorée + secousse au scellé, `fxOrage` éclairs
  fractals de Thor à l'ouverture, au scellé et au sacre), animations respectant prefers-reduced-motion
- Cartes, fiches, modale, barre de navigation, badges, champs de saisie (recherche, PIN, Régie), boutons de connexion et boutons (`.btn`,
  fond peint par ::before pour garder le halo) à coins coupés
  (biseaux haut gauche / bas droite par clip-path, liseré redessiné
  sur les biseaux ; halos des fiches portés par l'enveloppe `.missw`)
- Ciel animé en fond (`#sky`) : nébuleuses rouge / bleue / violette qui
  dérivent, 70 étoiles SVG dont certaines scintillent, étoile filante
- Fiche Miss : galerie (colonne `photos`, vignettes sous la photo), carte
  d'identité (âge, taille, poids, mensurations, métier) et boutons des
  réseaux sociaux (instagram, tiktok, facebook, youtube, x : lien ou
  @pseudo) ; colonnes ajoutées par `candidates-fiche.sql`
- Inclinaison 3D de la fiche volontairement discrète (±7°, lissée)
- Filtre de la régie (QG) : l'admin tape un nom ou une région, la galerie
  de tous les joueurs se filtre (`mf_config.filtre`, `filtre-regie.sql`)
- Écrins des fiches Miss selon le palmarès officiel : liseré rose pour
  le top 15, vibranium tournant pour les finalistes, rouge et or Iron Man tournant + halo
  battant + couronne + reflet balayant le portrait pour la Miss France

## Fonctionnement

- Identification : photo d'enfance + PIN 4 chiffres (PIN visibles dans
  l'onglet Régie de l'appli et dans Table Editor → `mf_joueurs`)
- 3 phases de jeu pilotées depuis la Régie :
  1. `selection15` : son équipe de 15 (parmi les 30) + essai MF Nº1
  2. `top5` : le vrai top 15 est coché en Régie → choix de ses 5 parmi
     ces 15 + essai Nº2 (galerie filtrée : les éliminées disparaissent)
  3. `ordre` : les 5 finalistes officielles cochées → chacun les classe
     de 1 (sa Miss France) à 5 (galerie réduite aux 5)
- Galerie « Recrues » (ex-Jeunettes) : réduite aux 5 finalistes dès qu'elles sont
  connues et jusqu'à la fin (`ordre`, `cloture`, `resultats`) ; en
  `resultats`, un bouton rouvre le rideau sur les éliminées, affichées
  en dessous des finalistes
  puis `cloture` (résultats des Miss saisis dans l'ordre des annonces,
  **aucun point visible par les joueurs**) et `resultats` (dévoilement du
  classement place par place, piloté par la Régie)
- Dévoilement final : `mf_config.reveal_n` = nombre de places déjà
  annoncées, en partant de la **dernière**. La Régie clique « Dévoiler la
  Nº X » ; le serveur ne renvoie que les places annoncées (les autres ne
  sortent pas de la base). Un joueur voit son détail quand sa place est
  appelée ; les graphiques du Benchmark n'apparaissent qu'une fois les
  N places annoncées (paillettes de sacre à ce moment-là)
- Classement au S.H.I.E.L.D. (ex-huissier) : à chaque phase, sélection complète exigée pour
  sceller son dossier (verrouillage serveur, récupérable tant que la
  phase est ouverte) ; badge « scellé » visible des autres
- Régie (onglet « QG », textes Marvel) : tableau complet compact avec recherche, compteurs Top 15 x/15
  et Finalistes x/5, enregistrement groupé en un clic, saisie QCM,
  bouton « Réinitialiser le jeu » (double confirmation, conserve
  joueurs et candidates)
- Scores calculés en cascade côté Supabase dès que la Régie enregistre
  les résultats réels ; QCM saisi à la main dans la Régie
- Barème : 5 pts/Miss du top 15, 10 pts/top 5, 10 pts/bon rang,
  50 pts essai 1, 25 pts essai 2 (modifiable dans `mf_config`)

## ⚠️ À faire avant d'inviter les joueurs

1. **Changer tous les PIN** dans Table Editor → `mf_joueurs` : le dépôt
   est public, les PIN d'origine du fichier `miss-france.sql` sont donc
   lisibles par tout le monde (dont les copains). Le script ne les
   écrasera pas (`on conflict do nothing`).
2. ~~Photos des joueurs~~ : fait (miniatures dans `site/miss/joueurs/`, noms de héros via `joueurs-noms.sql`)
3. ~~Pseudo « Tokio Hotel »~~ : renommé Black Widow

## Casting 2027

- `candidates-2027.sql` : les 31 Miss régionales officielles (âge,
  taille, métier, Instagram, 1 à 6 photos chacune hébergées dans
  `site/miss/candidates/`). Remplace le casting de test et efface les
  pronostics existants. Poids et mensurations non publiés.
- `candidates-portraits.sql` : portraits officiels (programme-tv.net,
  Le Figaro pour Tahiti, 16/11/2026) en photo principale + photo en
  pied, anciennes photos conservées ensuite. Sans effet sur les
  pronostics.
- `candidates-maillot.sql` : photos officielles en maillot (programme-tv.net,
  23/11/2026) en 2e et 3e photos, après le portrait. Tahiti : pas de photo
  individuelle publiée. Sans effet sur les pronostics.
- Ensuite : Régie → phase « Sélection des 15 » et distribuer l'URL + les PIN

## Notes techniques

- Clé Supabase « publishable » (`sb_publishable_…`) : ne PAS l'envoyer en
  en-tête `Authorization: Bearer` (ce n'est pas un JWT) — `apikey` seul
- Tables verrouillées par RLS : toutes les écritures et lectures
  sensibles passent par les fonctions `mf_*` qui vérifient le jeton
- Les sessions Claude Code n'ont pas d'accès à Supabase : les scripts
  SQL sont à exécuter par Romain dans le SQL Editor (l'accès aux sites
  de presse dépend du réglage réseau de l'environnement)
- Le sondage d'origine reste en ligne à la racine (`site/index.html`)
