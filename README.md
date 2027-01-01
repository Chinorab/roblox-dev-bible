# Roblox Dev Bible
**Du symptôme au test jouable.** Un guide francophone indépendant pour celles et ceux qui créent dans Roblox Studio, seuls ou avec un assistant de développement.

[Premier script](guides/depart.md) · [Atelier à deux joueurs](examples/camp/README.md) · [Guide des agents](guides/agents.md) · [Ateliers vidéo](sources/ateliers.md) · [Sources](sources/README.md) · [Tests](tests/README.md)

**37 fiches pratiques** dans 6 parcours · **10 modules Luau** · **40 ateliers vidéo** · **1 laboratoire multijoueur**

> Deux personnages veulent monter leur tente sur la même case. Qui a le dernier mot ? Le serveur. Dans [le laboratoire du camp](examples/camp/README.md), tu peux suivre la décision depuis le centre de la caméra jusqu’au retour du serveur. Aucun modèle externe ni achat nécessaire.

**Essai direct dans Studio** : décompresse le dépôt et ouvre [Bivouac.rbxlx](examples/camp/Bivouac.rbxlx) comme **nouveau lieu local**. Les quatre scripts y sont déjà. Lance deux clients, vise la même case libre devant le point de départ, puis tente de planter les deux tentes. [Protocole](examples/camp/README.md) · [Neuf défis complémentaires](sources/terrain.md). Le fichier a été compilé et inspecté, pas exécuté dans Studio.

## Choisis ton point d’entrée

| Si tu veux… | Commence ici |
| :-- | :-- |
| Comprendre Script, ModuleScript et Output | [Classe deux équipes à égalité](guides/depart.md) |
| Corriger un problème concret | Recherche le symptôme dans les tableaux ci-dessous. |
| Explorer sans connexion | Télécharge le ZIP du dépôt, décompresse-le, puis ouvre [sources/Explorer.html](sources/Explorer.html) dans ton navigateur. Les vidéos et sites d’origine restent en ligne. |
| Donner une mission précise à un agent | [Choix et copie des dossiers SKILL.md](guides/agents.md) |
| Vérifier ce qui est couvert | [Méthode et index des sources](sources/README.md) · [Exercices associés aux vidéos](sources/ateliers.md) |

Une **fiche** contient une situation, une intervention ordonnée, un piège à éviter et une preuve à obtenir. Le signe **◆** indique un module Luau joint à la fiche. Les exemples sont à adapter : une règle testée localement ne prouve pas qu’une scène a été validée dans Studio.

## Diagnostic express

| Observation | Vérifie d’abord | Puis seulement |
| :-- | :-- | :-- |
| Un PNJ piétine devant une sortie | [Volume de collision](skills/rbx-pont/SKILL.md) | [Progression vers le jalon](skills/rbx-chemins/SKILL.md) |
| Un son se double après la mort | [Durée de vie des abonnements](skills/rbx-session/SKILL.md) | [Déclencheur au pied](skills/rbx-pas/SKILL.md) |
| Une animation est invisible chez l’autre joueur | [Réplication de la piste](skills/rbx-animation/SKILL.md) | [Prise procédurale](skills/rbx-ik/SKILL.md) |
| Un achat paraît perdu | [Lecture du profil](skills/rbx-donnees/SKILL.md) | [Rejeu du reçu fictif](skills/rbx-boutique/SKILL.md) |
| Le jeu publié diffère de Play | [Version réellement jouée](skills/rbx-versions/SKILL.md) | [Comparaison des clients](skills/rbx-multi/SKILL.md) |

## En ligne de commande

Python 3.9+, sans dépendances. Remplace `python` par `py -3` sous Windows ou `python3` sur macOS/Linux si nécessaire. Pour la lecture manuelle, Python est facultatif.

```sh
python tools/bible.py list materiau
python tools/bible.py show rbx-pas
python tools/bible.py check
python tools/bible.py install rbx-pas rbx-ik --dest "../kit-studio"
```

La dernière commande est une **prévisualisation**. Ajoute `--apply` pour copier uniquement les deux dossiers demandés. Il n’y a ni installation globale ni écrasement. [Lire le mode d’emploi](guides/agents.md).

## Les six parcours

### 01 · Premiers systèmes

| Fiche | Cas concret |
| :-- | :-- |
| [Isoler la règle de jeu](skills/rbx-luau/SKILL.md) | Pourquoi le compteur de victoire se déclenche-t-il deux fois ? |
| [Un seul abonnement par vie](skills/rbx-session/SKILL.md) | Après trois morts, un clic joue quatre fois le même son. |
| [Valider une intention réseau](skills/rbx-remotes/SKILL.md) ◆ | Le joueur doit ouvrir un coffre, pas choisir la récompense. |
| [Reproduire un défaut à deux clients](skills/rbx-multi/SKILL.md) | Chez moi tout marche, mais mon ami ne voit pas la porte. |
| [Clore une partie sans double victoire](skills/rbx-manches/SKILL.md) ◆ | Affiche la bonne équipe à la fin, même sur une égalité. |
| [Retrouver la première divergence](skills/rbx-debug/SKILL.md) | Le bouton de relance disparaît une partie sur trois. |

### 02 · Construire et peupler le monde

| Fiche | Cas concret |
| :-- | :-- |
| [Monter une tente à plusieurs](skills/rbx-camp/SKILL.md) ◆ | Montre où poser la tente et explique les emplacements refusés. |
| [Fermer les brèches d’un pont](skills/rbx-pont/SKILL.md) | On traverse les barrières mais on bute sur une bordure invisible. |
| [Sortir un bot d’une boucle](skills/rbx-chemins/SKILL.md) ◆ | Mes bots marchent mais ne quittent jamais leur zone. |
| [Un PNJ qui sait renoncer](skills/rbx-garde/SKILL.md) | Le gardien change constamment de direction quand deux joueurs passent. |
| [Répartir les réapparitions](skills/rbx-spawn/SKILL.md) ◆ | Les deux équipes arrivent parfois dans une impasse. |
| [Prototyper une arène compacte](skills/rbx-carte/SKILL.md) | Le niveau ressemble à un couloir interminable. |
| [Traverser un monde chargé par zones](skills/rbx-stream/SKILL.md) | Une fois revenu au village je ne peux plus ouvrir certaines portes. |

### 03 · Animation, son et image

| Fiche | Cas concret |
| :-- | :-- |
| [Faire entendre le sol sous les pas](skills/rbx-pas/SKILL.md) ◆ | Quand je quitte le bois pour la pierre, le son doit changer au premier appui. |
| [Séparer ambiance, voix et effets](skills/rbx-mix/SKILL.md) | Je veux entendre les indications et les pas malgré le vent. |
| [Diagnostiquer le vocal sans bloquer la partie](skills/rbx-voix/SKILL.md) | L’icône du micro apparaît mais mon coéquipier ne m’entend pas. |
| [Poser une main R15 sur une poignée](skills/rbx-ik/SKILL.md) ◆ | La main gauche flotte devant la poignée quand le personnage marche. |
| [Répliquer une animation de personnage](skills/rbx-animation/SKILL.md) | Mon personnage salue, mais les autres ne le voient pas. |
| [Limiter les particules sans perdre le signal](skills/rbx-vfx/SKILL.md) ◆ | Les étincelles font chuter le débit d’images quand plusieurs joueurs se rejoignent. |
| [Garder la pluie hors des abris](skills/rbx-pluie/SKILL.md) | La pluie traverse le toit des maisons et s’arrête brutalement à la porte. |
| [Contrôler un modèle Blender dans Studio](skills/rbx-import/SKILL.md) | Une charnière pivote autour du centre du bâtiment après import. |

### 04 · Interface et interaction

| Fiche | Cas concret |
| :-- | :-- |
| [Faire tenir le salon sur un petit écran](skills/rbx-menu/SKILL.md) | Le panneau des bots passe sous le bandeau du joueur. |
| [Adapter le rendu aux préférences](skills/rbx-accessibilite/SKILL.md) | Quand le son est coupé, on ne sait plus que le pont va s’ouvrir. |
| [Une action, plusieurs appareils](skills/rbx-entrees/SKILL.md) | Ouvrir le sac sur téléphone et manette sans activer le saut. |
| [Rendre la caméra au bon avatar](skills/rbx-camera/SKILL.md) | Quand je quitte le salon, la caméra reste sur le mannequin. |
| [Des dialogues qui résistent aux interruptions](skills/rbx-dialogue/SKILL.md) | Je veux passer le texte sans choisir la réponse par erreur. |
| [Traduire sans casser les variables](skills/rbx-langues/SKILL.md) | Le texte de victoire en anglais ne tient plus en français. |

### 05 · Persistance et exploitation

| Fiche | Cas concret |
| :-- | :-- |
| [Migrer des sauvegardes sans les écraser](skills/rbx-donnees/SKILL.md) ◆ | Mes anciennes parties stockent gold et les nouvelles utilisent coins. |
| [Accorder un achat une seule fois](skills/rbx-boutique/SKILL.md) ◆ | Une nouvelle tentative sur le même reçu ne doit pas rendre les pièces deux fois. |
| [Distribuer une tâche entre serveurs](skills/rbx-file/SKILL.md) | Quand un serveur disparaît, la demande de groupe ne doit pas rester bloquée. |
| [Trouver les images lentes](skills/rbx-profil/SKILL.md) | Le jeu est fluide sauf à l’arrivée du train. |
| [Valider sur téléphone réel](skills/rbx-mobile/SKILL.md) | Sur mon PC tout va bien, sur téléphone ça ralentit après quelques parties. |
| [Revenir à une version saine](skills/rbx-versions/SKILL.md) | Mon correctif marche en Play mais pas dans le jeu lancé depuis Roblox. |

### 06 · Mesurer et améliorer

| Fiche | Cas concret |
| :-- | :-- |
| [Mesurer la première minute](skills/rbx-parcours/SKILL.md) | Combien de nouveaux joueurs posent leur première tente ? |
| [Tester une raison de rejouer](skills/rbx-retour/SKILL.md) | Est-ce que proposer une revanche donne vraiment envie de revenir ? |
| [Montrer le vrai jeu en une image](skills/rbx-miniature/SKILL.md) | Comment montrer une mécanique originale sans promettre une fonction absente ? |
| [Jouer avant d’expliquer](skills/rbx-accueil/SKILL.md) | Quand personne n’est connecté, le premier joueur attend et quitte. |

## Ce que les contrôles vérifient

Les [tests reproductibles](tests/README.md) couvrent le catalogue, les copies sélectives, la syntaxe des exemples et les règles de jeu sans moteur. Les validations de physique, d’audio, de réplication et de matériel sont détaillées à part. Ne confonds pas un protocole proposé avec un essai réalisé.

## Enrichir la bibliothèque

1. Pars d’un défaut reproductible. Évite les fiches qui se limitent à énumérer des API.
2. Crée un dossier `skills/rbx-sujet` avec un `SKILL.md` calqué sur [cet exemple](skills/rbx-pas/SKILL.md). Garde la description sur une ligne entre guillemets doubles, le titre, les sections Intervention et Preuve attendue. Lie une source Roblox indexée et les éventuels modules locaux.
3. Ajoute une ligne au sommaire, une contre-épreuve et, pour une règle pure, un test déterministe. Reconstruis l’explorateur avec `python sources/build.py` puis lance les contrôles.
4. Signale la portée de ton essai et ce qui reste à confirmer. N’inclus aucun identifiant privé, projet de joueur, média non autorisé ni donnée de production.

Ce projet n’est ni édité ni approuvé par Roblox. Les sources liées appartiennent à leurs auteurs. Les valeurs d’exemple sont des points de départ, pas des limites officielles du moteur.
