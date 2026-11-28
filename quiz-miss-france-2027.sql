-- ============================================================
-- Quiz : questions du test officiel de culture générale Miss France
-- 2027 (TF1). À coller dans Supabase → SQL Editor → Run.
-- REMPLACE toutes les questions du quiz : les réponses déjà données
-- (parties de test) sont effacées, les joueurs ne le sont pas.
-- ============================================================
do $do$
declare
  d jsonb := $qz$[
{
"titre": "Actualités",
"intro": "11 questions.",
"questions": [
{
"type": "qcm",
"options": [
"Le Parti républicain",
"Le Parti libertarien",
"Le Parti démocrate",
"Le Parti vert"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Lors des élections de mi-mandat de novembre 2026 aux États-Unis, quel parti a remporté la majorité des sièges à la Chambre des représentants ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"4 juillet",
"le 4 juillet",
"04 juillet",
"le 04 juillet",
"4/07",
"04/07",
"4 juillet 1776",
"July 4th",
"4th of July",
"July 4",
"Independence Day"
],
"exacte": false,
"enonce": "BONUS : À quelle date célèbre-t-on la fête nationale aux États-Unis ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Parce qu'il faut avoir moins de 50 ans",
"Parce que la Constitution limite à deux les mandats consécutifs",
"Parce qu'un ancien président doit attendre dix ans avant de se représenter",
"Parce que le président est désormais élu par le Parlement"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Pourquoi Emmanuel Macron ne peut-il pas se présenter à l’élection présidentielle de 2027 ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"La Dordogne",
"La Corrèze",
"La Charente",
"La Gironde"
],
"bonne_option": 3,
"acceptees": [],
"exacte": false,
"enonce": "Dans quel département de Nouvelle-Aquitaine un incendie exceptionnel a-t-il parcouru environ 42 000 hectares durant l'été 2026 ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Artemis",
"Epsilon",
"Odysseus",
"Spoutnik"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Comment s’appelait la mission spatiale de Sophie Adenot en 2026 ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Les cinq ans de l’attentat de Strasbourg",
"Les dix ans de l’attentat de Nice",
"Les quinze ans des attentats de Paris",
"Les vingt ans de l’attentat de Toulouse"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Quel anniversaire a été commémoré en France le 14 juillet 2026, en hommage aux victimes d’un attentat terroriste ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Michael Goldman",
"Mosimann",
"Nikos",
"Florent Pagny"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Qui est le nouveau directeur de la Star Academy ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Aitana Bonmatí",
"Sam Kerr",
"Ada Hegerberg",
"Alexia Putellas"
],
"bonne_option": 3,
"acceptees": [],
"exacte": false,
"enonce": "Quelle footballeuse a remporté le Ballon d'Or féminin 2026 ?",
"points": 1.0
},
{
"type": "multi",
"options": [
"États-Unis",
"Canada",
"Espagne",
"Mexique"
],
"bonne_option": null,
"acceptees": [
"États-Unis",
"Canada",
"Mexique"
],
"exacte": false,
"enonce": "Dans quels pays s’est déroulée la Coupe du monde de football 2026 ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"Espagne",
"l'Espagne",
"la Roja"
],
"exacte": false,
"enonce": "BONUS : Quel pays a remporté la Coupe du monde de football 2026 ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Helena",
"Charlotte Cardin",
"Theodora",
"Santa"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Quelle artiste a remporté quatre trophées aux Victoires de la musique 2026 ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Gims",
"M. Pokora",
"David Guetta",
"Kendji Girac"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Quel artiste détient, après l’édition 2026, le record du nombre total de trophées remportés depuis la création des NRJ Music Awards ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Télé 7 Jours",
"Télé-Loisirs",
"Télé Star",
"Paris Match"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Quel magazine de télévision, partenaire officiel de Miss France fête ses 40 ans en 2026 ?",
"points": 1.0
}
]
},
{
"titre": "Numérique et culture web",
"intro": "5 questions.",
"questions": [
{
"type": "qcm",
"options": [
"Un tournoi d’e-sport",
"Un marathon caritatif en streaming",
"Un festival de musique électronique",
"Une cérémonie récompensant les influenceurs"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Le Z Event, dont l’ultime édition s’est tenue en septembre 2026, est avant tout…",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Rachel Ojuromi (@giverachelashot)",
"Léna Mahfouf (@lenamahfouf)",
"Nava Rose (@the.navarose)",
"Angelica Hicks (@angelicahicks)"
],
"bonne_option": 0,
"acceptees": [],
"exacte": false,
"enonce": "Quelle créatrice de contenu, devenue célèbre en reproduisant des silhouettes de haute couture avec des vêtements de seconde main, a défilé pour Chanel en 2026 ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"13 ans",
"15 ans",
"16 ans",
"18 ans"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "En 2026, quel âge était au cœur des débats français sur la limitation de l’accès aux réseaux sociaux pour les mineurs ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"3018",
"3637",
"112",
"3630"
],
"bonne_option": 0,
"acceptees": [],
"exacte": false,
"enonce": "Quel numéro national peut être contacté en France pour obtenir de l'aide face au cyberharcèlement ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Un logiciel qui protège les données personnelles",
"Un système de paiement crypté",
"Un compte anonyme sur un réseau social",
"Une image, une vidéo ou un son truqué grâce notamment à l’IA"
],
"bonne_option": 3,
"acceptees": [],
"exacte": false,
"enonce": "Un « deepfake » est…",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"Intelligence artificielle",
"l'intelligence artificielle",
"Artificial intelligence"
],
"exacte": false,
"enonce": "BONUS : Que signifient les initiales IA ?",
"points": 1.0
}
]
},
{
"titre": "Arts",
"intro": "8 questions.",
"questions": [
{
"type": "qcm",
"options": [
"James Cameron",
"George Lucas",
"Christopher Nolan",
"Steven Spielberg"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Qui a créé la saga cinématographique Star Wars ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Construire des maquettes en allumettes",
"Collectionner des nains de jardin",
"Dresser des pigeons voyageurs",
"Fabriquer des meubles pour maisons de poupées"
],
"bonne_option": 0,
"acceptees": [],
"exacte": false,
"enonce": "Dans Le Dîner de cons, quelle passion occupe François Pignon pendant son temps libre ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Zendaya",
"Sydney Sweeney",
"Jenna Ortega",
"Millie Bobby Brown"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Quelle actrice interprète Mercredi Addams dans la série Mercredi ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Finn Wolfhard",
"Charlie Heaton",
"Noah Schnapp",
"Joe Keery"
],
"bonne_option": 3,
"acceptees": [],
"exacte": false,
"enonce": "Quel acteur de la série Stranger Things connaît également un grand succès dans la musique sous le nom de Djo ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Mozart",
"Beethoven",
"Vivaldi",
"Chopin"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "À quel compositeur doit-on Les Quatre Saisons ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Espagne",
"Mexique",
"Argentine",
"Chili"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Frida Kahlo était originaire de quel pays ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"La peinture",
"peinture",
"peintre",
"en peinture",
"les autoportraits"
],
"exacte": false,
"enonce": "BONUS : Dans quelle discipline artistique Frida Kahlo s'est-elle principalement illustrée ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Le cubisme",
"Le pop art",
"Le surréalisme",
"L’impressionnisme"
],
"bonne_option": 3,
"acceptees": [],
"exacte": false,
"enonce": "Claude Monet est l’une des grandes figures de quel mouvement artistique pictural ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Il a participé à une révolte contre le roi.",
"Il a volé un pain pour nourrir des enfants.",
"Il a été accusé d'un meurtre qu'il n'a pas commis.",
"Il a tenté de voler la couronne de France."
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Dans Les Misérables, pour quelle raison Jean Valjean est-il initialement condamné au bagne ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"Victor Hugo",
"Hugo"
],
"exacte": false,
"enonce": "BONUS : Quel écrivain est l'auteur des Misérables ?",
"points": 1.0
}
]
},
{
"titre": "Mode et histoire du vêtement",
"intro": "4 questions (la question en images sur les silhouettes n'est pas reprise).",
"questions": [
{
"type": "qcm",
"options": [
"La danse classique",
"La bicyclette",
"L'escrime",
"Le théâtre"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "À la fin du XIXe siècle, quelle activité a particulièrement contribué à faire accepter le port de la culotte bouffante et du pantalon chez les femmes ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"À ranger une montre de poche",
"À conserver une pièce pour le téléphone",
"À ranger un ticket de train",
"À transporter une miniature de parfum"
],
"bonne_option": 0,
"acceptees": [],
"exacte": false,
"enonce": "À quoi servait à l'origine la toute petite poche située à l'avant d'un jean Levi's, dont la première version a été créée en 1873 ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Jean Paul Gaultier",
"Pierre Cardin",
"Stella McCartney",
"Yves Saint Laurent"
],
"bonne_option": 3,
"acceptees": [],
"exacte": false,
"enonce": "Quel couturier a popularisé le smoking féminin dans les années 1960 ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Chanel",
"Dior",
"Balmain",
"Zara"
],
"bonne_option": 0,
"acceptees": [],
"exacte": false,
"enonce": "Matthieu Blazy dirige aujourd’hui la création de quelle maison ?",
"points": 1.0
}
]
},
{
"titre": "Histoire et citoyenneté",
"intro": "10 questions.",
"questions": [
{
"type": "qcm",
"options": [
"Louis XIV",
"Louis XV",
"Louis XVI",
"Louis XVIII"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Quel roi est associé à la Révolution française ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"Marie-Antoinette",
"Marie Antoinette",
"Marie-Antoinette d'Autriche",
"la reine Marie-Antoinette"
],
"exacte": false,
"enonce": "BONUS : Quelle reine est associée à la Révolution française ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Simone Veil",
"Louise Michel",
"Olympe de Gouges",
"Simone de Beauvoir"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "En 1791, quelle femme rédige la Déclaration des droits de la femme et de la citoyenne ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"L’Arc de Triomphe",
"Le Sacré-Cœur",
"La pyramide du Louvre",
"La tour Eiffel"
],
"bonne_option": 3,
"acceptees": [],
"exacte": false,
"enonce": "Quel monument était flambant neuf à l’Exposition universelle de Paris en 1889 ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"Gustave Eiffel",
"Eiffel",
"Monsieur Eiffel"
],
"exacte": false,
"enonce": "BONUS : Quel ingénieur a donné son nom au monument inauguré pour l'Exposition universelle de 1889 ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Alger",
"Londres",
"Paris",
"Washington"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Le 18 juin 1940, le général de Gaulle a lancé son célèbre appel depuis…",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Une République fédérale, laïque et monarchique",
"Une République fédérale, démocratique et sociale",
"Une République indivisible, laïque, démocratique et sociale",
"Une République indivisible, monarchique et sociale"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Selon l'article 1er de la Constitution française, comment la République française est-elle définie ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Mai 68",
"Les premiers pas de l’Homme sur la Lune",
"La chute du mur de Berlin",
"La mise en circulation de l’euro"
],
"bonne_option": 0,
"acceptees": [],
"exacte": false,
"enonce": "Lequel de ces événements a eu lieu en premier ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"La guerre de Cent Ans",
"La guerre froide",
"La Première Guerre mondiale",
"La Seconde Guerre mondiale"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Quel grand conflit mondial a pris fin en 1918 ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"1914",
"en 1914"
],
"exacte": false,
"enonce": "BONUS : En quelle année a commencé le grand conflit mondial qui a pris fin en 1918 ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Le président de la République",
"Le Premier ministre",
"Le président de l’Assemblée nationale",
"Le ministre de la Justice"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Lorsque les médias annoncent qu’une réunion a lieu « à Matignon », qui travaille normalement dans ce bâtiment ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Le Premier ministre",
"Le président de l’Assemblée nationale",
"Le président du Sénat",
"Le ministre de l’Intérieur"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "En France, si le président de la République démissionne, qui assure provisoirement ses fonctions ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"12",
"21",
"27",
"32"
],
"bonne_option": 0,
"acceptees": [],
"exacte": false,
"enonce": "Combien d'étoiles compte le drapeau de l'Union européenne ?",
"points": 1.0
}
]
},
{
"titre": "France et régions",
"intro": "4 questions.",
"questions": [
{
"type": "qcm",
"options": [
"L’Espagne",
"L’Allemagne",
"La Belgique",
"Le Brésil"
],
"bonne_option": 3,
"acceptees": [],
"exacte": false,
"enonce": "Avec quel pays la France partage-t-elle sa plus longue frontière terrestre ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Un seul",
"Deux",
"Trois",
"Aucun"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Grâce à ses territoires ultramarins, la France est présente dans combien des trois océans : Atlantique, Indien et Pacifique ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Le repas gastronomique des Français",
"La galette des rois",
"La chasse aux œufs de Pâques",
"Le réveillon du Nouvel An"
],
"bonne_option": 0,
"acceptees": [],
"exacte": false,
"enonce": "Laquelle de ces traditions françaises est inscrite au patrimoine culturel immatériel de l’UNESCO ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Le haka",
"Le 'ori Tahiti",
"Le maloya",
"Le séga"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Comment s'appelle la danse traditionnelle tahitienne, notamment mise à l'honneur lors du Heiva i Tahiti ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"Pacifique",
"océan Pacifique",
"l'océan Pacifique",
"le Pacifique",
"dans le Pacifique",
"dans l'océan Pacifique",
"Pacifique Sud",
"le Pacifique Sud",
"Pacific"
],
"exacte": false,
"enonce": "BONUS : Dans quel océan se trouve Tahiti ?",
"points": 1.0
}
]
},
{
"titre": "Histoire des Miss",
"intro": "3 questions.",
"questions": [
{
"type": "qcm",
"options": [
"Sophie Thalmann",
"Nathalie Marquay",
"Linda Hardy",
"Mareva Galanter"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Quelle Miss France a été la première élue lors d'une élection retransmise en direct à la télévision ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"1987",
"en 1987",
"Miss France 1987"
],
"exacte": false,
"enonce": "BONUS : La première Miss France élue en direct à la télévision a été sacrée Miss France de quelle année ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"1945",
"1951",
"1962",
"1970"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "En quelle année le concours Miss World a-t-il été créé ?",
"points": 1.0
},
{
"type": "multi",
"options": [
"Rachel Legrain-Trapani",
"Patricia Spehar",
"Angélique Angarni-Filopon",
"Malika Ménard"
],
"bonne_option": null,
"acceptees": [
"Rachel Legrain-Trapani",
"Patricia Spehar",
"Angélique Angarni-Filopon"
],
"exacte": false,
"enonce": "Qui a été sacrée Miss France au Futuroscope ?",
"points": 1.0
}
]
},
{
"titre": "Sciences",
"intro": "6 questions.",
"questions": [
{
"type": "qcm",
"options": [
"Le foie",
"Les poumons",
"La peau",
"L’intestin"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Quel est le plus grand organe du corps humain ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Les virus",
"Les bactéries",
"Les allergies",
"Les champignons uniquement"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Les antibiotiques sont conçus principalement pour lutter contre…",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Un",
"Deux",
"Trois",
"Huit"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Une pieuvre possède huit bras. Mais combien de cœurs a-t-elle ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Oui, plus vite",
"Oui, plus lentement",
"Non",
"Uniquement à très haute fréquence"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Le son peut-il se propager dans le vide ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Parce que l’éclair se produit avant le tonnerre",
"Parce que la lumière se déplace plus vite que le son",
"Parce que le vent ralentit le son",
"Parce que le tonnerre vient des nuages plus élevés"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Lors d’un orage, pourquoi voit-on généralement l’éclair avant d’entendre le tonnerre ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"115 €",
"120 €",
"125 €",
"130 €"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Un produit coûte 120 €. Après une réduction de 20 %, son prix augmente de 25 %. Quel est son prix final ?",
"points": 1.0
}
]
},
{
"titre": "Français",
"intro": "8 questions.",
"questions": [
{
"type": "qcm",
"options": [
"Deux milles huit cent",
"Deux mille huit cent",
"Deux milles huit cents",
"Deux mille huit cents"
],
"bonne_option": 3,
"acceptees": [],
"exacte": false,
"enonce": "Comment écrit-on 2 800 en toutes lettres ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Elle est sensée arriver à 18 heures.",
"Elle est censée arriver à 18 heures.",
"Elle est censé arriver à 18 heures.",
"Elle est sensé arriver à 18 heures."
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Quelle phrase est correctement écrite ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Il faut pallier à ce problème.",
"Il faut pallier de ce problème.",
"Il faut pallier ce problème.",
"Il faut pallier avec ce problème."
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Laquelle de ces phrases est correcte ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Découvrir le poteau rose",
"Découvrir le pot aux roses",
"Découvrir le pot au rose",
"Découvrir le poteau aux roses"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "Quelle expression signifie « découvrir un secret » ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Une ancienne coiffure féminine",
"Une danse folklorique",
"Une idée extravagante ou une absurdité",
"Une variété de poule"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Que désigne le mot « coquecigrue » ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Monter en haut",
"Prévoir à l'avance",
"Sortir dehors",
"Monter sur scène"
],
"bonne_option": 3,
"acceptees": [],
"exacte": false,
"enonce": "Parmi ces quatre expressions, laquelle n'est pas un pléonasme ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Marco",
"Liam",
"Daniel",
"Nabil"
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "Lequel de ces prénoms n’est pas l’anagramme du nom d’un pays ?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Ils résolvent",
"Ils résoudent",
"Ils résoluent",
"Ils résoudront"
],
"bonne_option": 0,
"acceptees": [],
"exacte": false,
"enonce": "Quelle est la forme correcte du verbe « résoudre » à la troisième personne du pluriel du présent de l'indicatif ?",
"points": 1.0
}
]
},
{
"titre": "Anglais",
"intro": "A Summer Abroad\n\nWhen Emma turned eighteen, she (1) ___ (to decide) to spend a month in Ireland. She (2) ___ (never / to fly) on her own before, so she felt excited but also a little worried. At first, everyday conversations (3) ___ (to be) difficult. Emma was not used to speaking English all day, even though she had studied the language (4) ___ she was twelve. One afternoon, while she (5) ___ (to walk) through a small town, she got lost. A woman who worked in a bookshop helped her find her way and invited her to a local music festival. There, Emma (6) ___ (to meet) people from several countries. By the end of the evening, she had made new (7) ___ and felt much more confident. Back home, Emma realised that the best part of her (8) ___ had not been the places she visited. It was discovering that she could manage unfamiliar situations. She now tells her friends that leaving their comfort zone can be difficult, but rewarding.\n\nComplete gaps 1 to 8 with the correct word or verb form (verb in brackets: use the correct tense or form; other gaps: one suitable word). Then answer the last two questions.",
"questions": [
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"decided"
],
"exacte": true,
"enonce": "Gap (1) : When Emma turned eighteen, she ___ (to decide) to spend a month in Ireland.",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"had never flown",
"had not flown",
"hadn't flown",
"hadn't ever flown",
"had never ever flown"
],
"exacte": true,
"enonce": "Gap (2) : She ___ (never / to fly) on her own before.",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"were"
],
"exacte": true,
"enonce": "Gap (3) : At first, everyday conversations ___ (to be) difficult.",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"since"
],
"exacte": true,
"enonce": "Gap (4) : …even though she had studied the language ___ she was twelve.",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"was walking",
"walked"
],
"exacte": true,
"enonce": "Gap (5) : One afternoon, while she ___ (to walk) through a small town, she got lost.",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"met"
],
"exacte": true,
"enonce": "Gap (6) : There, Emma ___ (to meet) people from several countries.",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"friends",
"acquaintances",
"contacts",
"connections",
"memories"
],
"exacte": true,
"enonce": "Gap (7) : By the end of the evening, she had made new ___ and felt much more confident.",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"trip",
"stay",
"journey",
"experience",
"holiday",
"adventure",
"visit"
],
"exacte": true,
"enonce": "Gap (8) : …the best part of her ___ had not been the places she visited.",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Avoiding conversations with strangers",
"Meeting people and dealing with an unexpected situation",
"Studying English only from books",
"Travelling with her family"
],
"bonne_option": 1,
"acceptees": [],
"exacte": false,
"enonce": "What helped Emma become more confident?",
"points": 1.0
},
{
"type": "qcm",
"options": [
"Travelling is enjoyable only when everything goes as planned.",
"Learning a language is impossible without living abroad.",
"New experiences can help people become more independent.",
"Visiting famous places is the most important part of a trip."
],
"bonne_option": 2,
"acceptees": [],
"exacte": false,
"enonce": "What is the main message of the text?",
"points": 1.0
}
]
},
{
"titre": "Logique",
"intro": "7 énigmes, réponds en toutes lettres ou en chiffres (les énigmes à dessiner ne sont pas reprises).",
"questions": [
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"9",
"neuf",
"9 moutons",
"neuf moutons",
"il en reste 9",
"il lui en reste 9"
],
"exacte": false,
"enonce": "Un berger possède 17 moutons. Tous sauf 9 s'enfuient. Combien lui en reste-t-il ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"Deuxième",
"2e",
"2ème",
"2eme",
"second",
"seconde",
"2",
"deuxieme place",
"2e place",
"la deuxième place",
"la deuxième"
],
"exacte": false,
"enonce": "Dans une course, vous dépassez la personne qui est deuxième. À quelle place êtes-vous désormais ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"3",
"trois",
"3 personnes",
"trois personnes",
"3 hommes",
"trois hommes"
],
"exacte": false,
"enonce": "Dans une voiture, il y a 2 pères, 2 fils, 1 grand-père et 1 petit-fils. Combien y a-t-il de personnes dans la voiture ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"5 minutes",
"cinq minutes",
"5 min",
"5",
"cinq",
"5mn",
"5 mn",
"toujours 5 minutes"
],
"exacte": false,
"enonce": "5 machines fabriquent 5 objets en 5 minutes. Combien faut-il de temps à 100 machines identiques pour fabriquer 100 objets ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"10 centimes et 20 centimes",
"20 centimes et 10 centimes",
"10 et 20 centimes",
"20 et 10 centimes",
"10 et 20",
"20 et 10",
"une pièce de 10 et une pièce de 20",
"une pièce de 20 et une pièce de 10",
"10 cts et 20 cts",
"20 cts et 10 cts",
"0,10 et 0,20",
"0,20 et 0,10"
],
"exacte": false,
"enonce": "Deux pièces totalisent 30 centimes. L'une des deux n'est pas une pièce de 10 centimes. Quelles sont ces deux pièces ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"50",
"cinquante"
],
"exacte": false,
"enonce": "Quel nombre complète logiquement cette suite : 100 – 200 – 50 – 100 – 25 – ?",
"points": 1.0
},
{
"type": "libre",
"options": [],
"bonne_option": null,
"acceptees": [
"7 h",
"7h",
"7h00",
"7 h 00",
"7:00",
"7 heures",
"sept heures",
"19 h",
"19h",
"19h00",
"19:00",
"19 heures",
"7"
],
"exacte": false,
"enonce": "Une horloge indique successivement 3 h 00, puis 4 h 20, puis 5 h 40. Quelle heure indiquera la suivante ?",
"points": 1.0
}
]
}
]$qz$;
  th jsonb; qu jsonb; v_tid bigint; v_t int := 0; v_o int;
begin
  delete from qz_themes where true;
  update qz_config set titre = 'Le Quiz Miss France 2027',
    intro = $qz$Le test officiel de culture générale passé par les 31 candidates à Miss France 2027 lors de leur voyage de préparation à Saint-Martin (questions publiées par TF1). Une page par thème, les questions BONUS rapportent un point de plus. À vos crayons !$qz$ where id = 1;
  for th in select value from jsonb_array_elements(d) loop
    v_t := v_t + 1; v_o := 0;
    insert into qz_themes (titre, intro, ordre) values (th->>'titre', th->>'intro', v_t) returning id into v_tid;
    for qu in select value from jsonb_array_elements(th->'questions') loop
      v_o := v_o + 1;
      insert into qz_questions (theme_id, ordre, type, enonce, options, bonne_option, acceptees, points, exacte)
      values (v_tid, v_o, qu->>'type', qu->>'enonce',
              array(select jsonb_array_elements_text(qu->'options')),
              (qu->>'bonne_option')::int,
              array(select jsonb_array_elements_text(qu->'acceptees')),
              (qu->>'points')::numeric, (qu->>'exacte')::boolean);
    end loop;
  end loop;
  perform qz_recalc_scores();
end $do$;

select (select count(*) from qz_themes) as themes, (select count(*) from qz_questions) as questions;
