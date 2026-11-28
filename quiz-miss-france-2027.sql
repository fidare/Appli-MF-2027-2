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
"enonce": "Lors des élections de mi-mandat de novembre 2026 aux États-Unis, quel parti a remporté la majorité des sièges à la Chambre des représentants ?",
"options": [
"Le Parti républicain",
"Le Parti libertarien",
"Le Parti démocrate",
"Le Parti vert"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "libre",
"enonce": "BONUS : À quelle date célèbre-t-on la fête nationale aux États-Unis ?",
"options": [],
"bonne_option": null,
"acceptees": [
"4 juillet",
"le 4 juillet",
"4 juillet 1776",
"July 4th",
"4th of July",
"Independence Day"
],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Pourquoi Emmanuel Macron ne peut-il pas se présenter à l’élection présidentielle de 2027 ?",
"options": [
"Parce qu'il faut avoir moins de 50 ans",
"Parce que la Constitution limite à deux les mandats consécutifs",
"Parce qu'un ancien président doit attendre dix ans avant de se représenter",
"Parce que le président est désormais élu par le Parlement"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Dans quel département de Nouvelle-Aquitaine un incendie exceptionnel a-t-il parcouru environ 42 000 hectares durant l'été 2026 ?",
"options": [
"La Dordogne",
"La Corrèze",
"La Charente",
"La Gironde"
],
"bonne_option": 3,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Comment s’appelait la mission spatiale de Sophie Adenot en 2026 ?",
"options": [
"Artemis",
"Epsilon",
"Odysseus",
"Spoutnik"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quel anniversaire a été commémoré en France le 14 juillet 2026, en hommage aux victimes d’un attentat terroriste ?",
"options": [
"Les cinq ans de l’attentat de Strasbourg",
"Les dix ans de l’attentat de Nice",
"Les quinze ans des attentats de Paris",
"Les vingt ans de l’attentat de Toulouse"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Qui est le nouveau directeur de la Star Academy ?",
"options": [
"Michael Goldman",
"Mosimann",
"Nikos",
"Florent Pagny"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quelle footballeuse a remporté le Ballon d'Or féminin 2026 ?",
"options": [
"Aitana Bonmatí",
"Sam Kerr",
"Ada Hegerberg",
"Alexia Putellas"
],
"bonne_option": 3,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Dans lequel de ces pays s'est déroulée la Coupe du monde de football 2026 ? (Plusieurs options sont justes, une seule suffit.)",
"options": [
"États-Unis",
"Canada",
"Espagne",
"Mexique"
],
"bonne_option": 0,
"acceptees": [
"Canada",
"Mexique"
],
"points": 1.0
},
{
"type": "libre",
"enonce": "BONUS : Quel pays l’a remportée ?",
"options": [],
"bonne_option": null,
"acceptees": [
"Espagne",
"l'Espagne",
"la Roja"
],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quelle artiste a remporté quatre trophées aux Victoires de la musique 2026 ?",
"options": [
"Helena",
"Charlotte Cardin",
"Theodora",
"Santa"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quel artiste détient, après l’édition 2026, le record du nombre total de trophées remportés depuis la création des NRJ Music Awards ?",
"options": [
"Gims",
"M. Pokora",
"David Guetta",
"Kendji Girac"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quel magazine de télévision, partenaire officiel de Miss France fête ses 40 ans en 2026 ?",
"options": [
"Télé 7 Jours",
"Télé-Loisirs",
"Télé Star",
"Paris Match"
],
"bonne_option": 1,
"acceptees": [],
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
"enonce": "Le Z Event, dont l’ultime édition s’est tenue en septembre 2026, est avant tout…",
"options": [
"Un tournoi d’e-sport",
"Un marathon caritatif en streaming",
"Un festival de musique électronique",
"Une cérémonie récompensant les influenceurs"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quelle créatrice de contenu, devenue célèbre en reproduisant des silhouettes de haute couture avec des vêtements de seconde main, a défilé pour Chanel en 2026 ?",
"options": [
"Rachel Ojuromi (@giverachelashot)",
"Léna Mahfouf (@lenamahfouf)",
"Nava Rose (@the.navarose)",
"Angelica Hicks (@angelicahicks)"
],
"bonne_option": 0,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "En 2026, quel âge était au cœur des débats français sur la limitation de l’accès aux réseaux sociaux pour les mineurs ?",
"options": [
"13 ans",
"15 ans",
"16 ans",
"18 ans"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quel numéro national peut être contacté en France pour obtenir de l'aide face au cyberharcèlement ?",
"options": [
"3018",
"3637",
"112",
"3630"
],
"bonne_option": 0,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Un « deepfake » est…",
"options": [
"Un logiciel qui protège les données personnelles",
"Un système de paiement crypté",
"Un compte anonyme sur un réseau social",
"Une image, une vidéo ou un son truqué grâce notamment à l’IA"
],
"bonne_option": 3,
"acceptees": [],
"points": 1.0
},
{
"type": "libre",
"enonce": "BONUS : Que signifient les initiales IA ?",
"options": [],
"bonne_option": null,
"acceptees": [
"Intelligence artificielle",
"l'intelligence artificielle",
"Artificial intelligence"
],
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
"enonce": "Qui a créé la saga cinématographique Star Wars ?",
"options": [
"James Cameron",
"George Lucas",
"Christopher Nolan",
"Steven Spielberg"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Dans Le Dîner de cons, quelle passion occupe François Pignon pendant son temps libre ?",
"options": [
"Construire des maquettes en allumettes",
"Collectionner des nains de jardin",
"Dresser des pigeons voyageurs",
"Fabriquer des meubles pour maisons de poupées"
],
"bonne_option": 0,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quelle actrice interprète Mercredi Addams dans la série Mercredi ?",
"options": [
"Zendaya",
"Sydney Sweeney",
"Jenna Ortega",
"Millie Bobby Brown"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quel acteur de la série Stranger Things connaît également un grand succès dans la musique sous le nom de Djo ?",
"options": [
"Finn Wolfhard",
"Charlie Heaton",
"Noah Schnapp",
"Joe Keery"
],
"bonne_option": 3,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "À quel compositeur doit-on Les Quatre Saisons ?",
"options": [
"Mozart",
"Beethoven",
"Vivaldi",
"Chopin"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Frida Kahlo était originaire de quel pays ?",
"options": [
"Espagne",
"Mexique",
"Argentine",
"Chili"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "libre",
"enonce": "BONUS : Dans quelle discipline artistique s’est-elle principalement illustrée ?",
"options": [],
"bonne_option": null,
"acceptees": [
"La peinture",
"peinture",
"peintre",
"peintre"
],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Claude Monet est l’une des grandes figures de quel mouvement artistique pictural ?",
"options": [
"Le cubisme",
"Le pop art",
"Le surréalisme",
"L’impressionnisme"
],
"bonne_option": 3,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Dans Les Misérables, pour quelle raison Jean Valjean est-il initialement condamné au bagne ?",
"options": [
"Il a participé à une révolte contre le roi.",
"Il a volé un pain pour nourrir des enfants.",
"Il a été accusé d'un meurtre qu'il n'a pas commis.",
"Il a tenté de voler la couronne de France."
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "libre",
"enonce": "BONUS : Quel écrivain est l’auteur de ce roman ?",
"options": [],
"bonne_option": null,
"acceptees": [
"Victor Hugo",
"Hugo"
],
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
"enonce": "À la fin du XIXe siècle, quelle activité a particulièrement contribué à faire accepter le port de la culotte bouffante et du pantalon chez les femmes ?",
"options": [
"La danse classique",
"La bicyclette",
"L'escrime",
"Le théâtre"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "À quoi servait à l'origine la toute petite poche située à l'avant d'un jean Levi's, dont la première version a été créée en 1873 ?",
"options": [
"À ranger une montre de poche",
"À conserver une pièce pour le téléphone",
"À ranger un ticket de train",
"À transporter une miniature de parfum"
],
"bonne_option": 0,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quel couturier a popularisé le smoking féminin dans les années 1960 ?",
"options": [
"Jean Paul Gaultier",
"Pierre Cardin",
"Stella McCartney",
"Yves Saint Laurent"
],
"bonne_option": 3,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Matthieu Blazy dirige aujourd’hui la création de quelle maison ?",
"options": [
"Chanel",
"Dior",
"Balmain",
"Zara"
],
"bonne_option": 0,
"acceptees": [],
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
"enonce": "Quel roi est associé à la Révolution française ?",
"options": [
"Louis XIV",
"Louis XV",
"Louis XVI",
"Louis XVIII"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "libre",
"enonce": "BONUS : et la reine?",
"options": [],
"bonne_option": null,
"acceptees": [
"Marie-Antoinette",
"Marie Antoinette",
"Marie-Antoinette d'Autriche"
],
"points": 1.0
},
{
"type": "qcm",
"enonce": "En 1791, quelle femme rédige la Déclaration des droits de la femme et de la citoyenne ?",
"options": [
"Simone Veil",
"Louise Michel",
"Olympe de Gouges",
"Simone de Beauvoir"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quel monument était flambant neuf à l’Exposition universelle de Paris en 1889 ?",
"options": [
"L’Arc de Triomphe",
"Le Sacré-Cœur",
"La pyramide du Louvre",
"La tour Eiffel"
],
"bonne_option": 3,
"acceptees": [],
"points": 1.0
},
{
"type": "libre",
"enonce": "BONUS : Quel est le nom de l’ingénieur qui a donné son nom à ce monument ?",
"options": [],
"bonne_option": null,
"acceptees": [
"Gustave Eiffel",
"Eiffel"
],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Le 18 juin 1940, le général de Gaulle a lancé son célèbre appel depuis…",
"options": [
"Alger",
"Londres",
"Paris",
"Washington"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Selon l'article 1er de la Constitution française, comment la République française est-elle définie ?",
"options": [
"Une République fédérale, laïque et monarchique",
"Une République fédérale, démocratique et sociale",
"Une République indivisible, laïque, démocratique et sociale",
"Une République indivisible, monarchique et sociale"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Lequel de ces événements a eu lieu en premier ?",
"options": [
"Mai 68",
"Les premiers pas de l’Homme sur la Lune",
"La chute du mur de Berlin",
"La mise en circulation de l’euro"
],
"bonne_option": 0,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quel grand conflit mondial a pris fin en 1918 ?",
"options": [
"La guerre de Cent Ans",
"La guerre froide",
"La Première Guerre mondiale",
"La Seconde Guerre mondiale"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "libre",
"enonce": "BONUS : Et en quelle année a-t-il commencé ?",
"options": [],
"bonne_option": null,
"acceptees": [
"1914"
],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Lorsque les médias annoncent qu’une réunion a lieu « à Matignon », qui travaille normalement dans ce bâtiment ?",
"options": [
"Le président de la République",
"Le Premier ministre",
"Le président de l’Assemblée nationale",
"Le ministre de la Justice"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "En France, si le président de la République démissionne, qui assure provisoirement ses fonctions ?",
"options": [
"Le Premier ministre",
"Le président de l’Assemblée nationale",
"Le président du Sénat",
"Le ministre de l’Intérieur"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Combien d'étoiles compte le drapeau de l'Union européenne ?",
"options": [
"12",
"21",
"27",
"32"
],
"bonne_option": 0,
"acceptees": [],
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
"enonce": "Avec quel pays la France partage-t-elle sa plus longue frontière terrestre ?",
"options": [
"L’Espagne",
"L’Allemagne",
"La Belgique",
"Le Brésil"
],
"bonne_option": 3,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Grâce à ses territoires ultramarins, la France est présente dans combien des trois océans : Atlantique, Indien et Pacifique ?",
"options": [
"Un seul",
"Deux",
"Trois",
"Aucun"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Laquelle de ces traditions françaises est inscrite au patrimoine culturel immatériel de l’UNESCO ?",
"options": [
"Le repas gastronomique des Français",
"La galette des rois",
"La chasse aux œufs de Pâques",
"Le réveillon du Nouvel An"
],
"bonne_option": 0,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Comment s'appelle la danse traditionnelle tahitienne, notamment mise à l'honneur lors du Heiva i Tahiti ?",
"options": [
"Le haka",
"Le 'ori Tahiti",
"Le maloya",
"Le séga"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "libre",
"enonce": "BONUS : Dans quel océan se trouve Tahiti ?",
"options": [],
"bonne_option": null,
"acceptees": [
"Pacifique",
"océan Pacifique",
"l'océan Pacifique",
"Pacific"
],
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
"enonce": "Quelle Miss France a été la première élue lors d'une élection retransmise en direct à la télévision ?",
"options": [
"Sophie Thalmann",
"Nathalie Marquay",
"Linda Hardy",
"Mareva Galanter"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "libre",
"enonce": "BONUS : Cette miss a été sacrée Miss France de quelle année ?",
"options": [],
"bonne_option": null,
"acceptees": [
"1987",
"Miss France 1987"
],
"points": 1.0
},
{
"type": "qcm",
"enonce": "En quelle année le concours Miss World a-t-il été créé ?",
"options": [
"1945",
"1951",
"1962",
"1970"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Laquelle de ces Miss France a été sacrée au Futuroscope ? (Plusieurs options sont justes, une seule suffit.)",
"options": [
"Rachel Legrain-Trapani",
"Patricia Spehar",
"Angélique Angarni-Filopon",
"Malika Ménard"
],
"bonne_option": 0,
"acceptees": [
"Patricia Spehar",
"Angélique Angarni-Filopon"
],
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
"enonce": "Quel est le plus grand organe du corps humain ?",
"options": [
"Le foie",
"Les poumons",
"La peau",
"L’intestin"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Les antibiotiques sont conçus principalement pour lutter contre…",
"options": [
"Les virus",
"Les bactéries",
"Les allergies",
"Les champignons uniquement"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Une pieuvre possède huit bras. Mais combien de cœurs a-t-elle ?",
"options": [
"Un",
"Deux",
"Trois",
"Huit"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Le son peut-il se propager dans le vide ?",
"options": [
"Oui, plus vite",
"Oui, plus lentement",
"Non",
"Uniquement à très haute fréquence"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Lors d’un orage, pourquoi voit-on généralement l’éclair avant d’entendre le tonnerre ?",
"options": [
"Parce que l’éclair se produit avant le tonnerre",
"Parce que la lumière se déplace plus vite que le son",
"Parce que le vent ralentit le son",
"Parce que le tonnerre vient des nuages plus élevés"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Un produit coûte 120 €. Après une réduction de 20 %, son prix augmente de 25 %. Quel est son prix final ?",
"options": [
"115 €",
"120 €",
"125 €",
"130 €"
],
"bonne_option": 1,
"acceptees": [],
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
"enonce": "Comment écrit-on 2 800 en toutes lettres ?",
"options": [
"Deux milles huit cent",
"Deux mille huit cent",
"Deux milles huit cents",
"Deux mille huit cents"
],
"bonne_option": 3,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quelle phrase est correctement écrite ?",
"options": [
"Elle est sensée arriver à 18 heures.",
"Elle est censée arriver à 18 heures.",
"Elle est censé arriver à 18 heures.",
"Elle est sensé arriver à 18 heures."
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Laquelle de ces phrases est correcte ?",
"options": [
"Il faut pallier à ce problème.",
"Il faut pallier de ce problème.",
"Il faut pallier ce problème.",
"Il faut pallier avec ce problème."
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quelle expression signifie « découvrir un secret » ?",
"options": [
"Découvrir le poteau rose",
"Découvrir le pot aux roses",
"Découvrir le pot au rose",
"Découvrir le poteau aux roses"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Que désigne le mot « coquecigrue » ?",
"options": [
"Une ancienne coiffure féminine",
"Une danse folklorique",
"Une idée extravagante ou une absurdité",
"Une variété de poule"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Parmi ces quatre expressions, laquelle n'est pas un pléonasme ?",
"options": [
"Monter en haut",
"Prévoir à l'avance",
"Sortir dehors",
"Monter sur scène"
],
"bonne_option": 3,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Lequel de ces prénoms n’est pas l’anagramme du nom d’un pays ?",
"options": [
"Marco",
"Liam",
"Daniel",
"Nabil"
],
"bonne_option": 2,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "Quelle est la forme correcte du verbe « résoudre » à la troisième personne du pluriel du présent de l'indicatif ?",
"options": [
"Ils résolvent",
"Ils résoudent",
"Ils résoluent",
"Ils résoudront"
],
"bonne_option": 0,
"acceptees": [],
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
"enonce": "Gap (1) : When Emma turned eighteen, she ___ (to decide) to spend a month in Ireland.",
"options": [],
"bonne_option": null,
"acceptees": [
"decided"
],
"points": 1.0
},
{
"type": "libre",
"enonce": "Gap (2) : She ___ (never / to fly) on her own before.",
"options": [],
"bonne_option": null,
"acceptees": [
"had never flown",
"had not flown",
"hadn't flown",
"hadn't ever flown",
"had never ever flown"
],
"points": 1.0
},
{
"type": "libre",
"enonce": "Gap (3) : At first, everyday conversations ___ (to be) difficult.",
"options": [],
"bonne_option": null,
"acceptees": [
"were"
],
"points": 1.0
},
{
"type": "libre",
"enonce": "Gap (4) : …even though she had studied the language ___ she was twelve.",
"options": [],
"bonne_option": null,
"acceptees": [
"since"
],
"points": 1.0
},
{
"type": "libre",
"enonce": "Gap (5) : One afternoon, while she ___ (to walk) through a small town, she got lost.",
"options": [],
"bonne_option": null,
"acceptees": [
"was walking",
"walked"
],
"points": 1.0
},
{
"type": "libre",
"enonce": "Gap (6) : There, Emma ___ (to meet) people from several countries.",
"options": [],
"bonne_option": null,
"acceptees": [
"met"
],
"points": 1.0
},
{
"type": "libre",
"enonce": "Gap (7) : By the end of the evening, she had made new ___ and felt much more confident.",
"options": [],
"bonne_option": null,
"acceptees": [
"friends",
"acquaintances",
"contacts",
"connections",
"memories"
],
"points": 1.0
},
{
"type": "libre",
"enonce": "Gap (8) : …the best part of her ___ had not been the places she visited.",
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
"points": 1.0
},
{
"type": "qcm",
"enonce": "What helped Emma become more confident?",
"options": [
"Avoiding conversations with strangers",
"Meeting people and dealing with an unexpected situation",
"Studying English only from books",
"Travelling with her family"
],
"bonne_option": 1,
"acceptees": [],
"points": 1.0
},
{
"type": "qcm",
"enonce": "What is the main message of the text?",
"options": [
"Travelling is enjoyable only when everything goes as planned.",
"Learning a language is impossible without living abroad.",
"New experiences can help people become more independent.",
"Visiting famous places is the most important part of a trip."
],
"bonne_option": 2,
"acceptees": [],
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
"enonce": "Un berger possède 17 moutons. Tous sauf 9 s'enfuient. Combien lui en reste-t-il ?",
"options": [],
"bonne_option": null,
"acceptees": [
"9",
"neuf",
"9 moutons",
"neuf moutons"
],
"points": 1.0
},
{
"type": "libre",
"enonce": "Dans une course, vous dépassez la personne qui est deuxième. À quelle place êtes-vous désormais ?",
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
"points": 1.0
},
{
"type": "libre",
"enonce": "Dans une voiture, il y a 2 pères, 2 fils, 1 grand-père et 1 petit-fils. Combien y a-t-il de personnes dans la voiture ?",
"options": [],
"bonne_option": null,
"acceptees": [
"3",
"trois",
"3 personnes",
"trois personnes"
],
"points": 1.0
},
{
"type": "libre",
"enonce": "5 machines fabriquent 5 objets en 5 minutes. Combien faut-il de temps à 100 machines identiques pour fabriquer 100 objets ?",
"options": [],
"bonne_option": null,
"acceptees": [
"5 minutes",
"cinq minutes",
"5 min",
"5",
"cinq",
"5mn"
],
"points": 1.0
},
{
"type": "libre",
"enonce": "Deux pièces totalisent 30 centimes. L'une des deux n'est pas une pièce de 10 centimes. Quelles sont ces deux pièces ?",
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
"points": 1.0
},
{
"type": "libre",
"enonce": "Quel nombre complète logiquement cette suite : 100 – 200 – 50 – 100 – 25 – ?",
"options": [],
"bonne_option": null,
"acceptees": [
"50",
"cinquante"
],
"points": 1.0
},
{
"type": "libre",
"enonce": "Une horloge indique successivement 3 h 00, puis 4 h 20, puis 5 h 40. Quelle heure indiquera la suivante ?",
"options": [],
"bonne_option": null,
"acceptees": [
"7 h",
"7h",
"7h00",
"7 h 00",
"7 heures",
"sept heures",
"19 h",
"19h",
"19h00",
"19 heures",
"7"
],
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
      insert into qz_questions (theme_id, ordre, type, enonce, options, bonne_option, acceptees, points)
      values (v_tid, v_o, qu->>'type', qu->>'enonce',
              array(select jsonb_array_elements_text(qu->'options')),
              (qu->>'bonne_option')::int,
              array(select jsonb_array_elements_text(qu->'acceptees')),
              (qu->>'points')::numeric);
    end loop;
  end loop;
  perform qz_recalc_scores();
end $do$;

select (select count(*) from qz_themes) as themes, (select count(*) from qz_questions) as questions;
