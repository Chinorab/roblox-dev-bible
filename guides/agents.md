# Utiliser les fiches avec un assistant de développement

## Sans installation

Une fiche est un dossier autonome, pas un plugin Studio. Fournis à l’agent le fichier SKILL.md de la compétence voulue et, s’il en contient, ses fichiers Luau. S’il peut lire le dépôt, indique simplement le chemin. Décris le résultat voulu, les éléments à préserver et la preuve attendue.

> Lis skills/rbx-pas/SKILL.md et son module. Inspecte d’abord les pistes et les sons existants. Explique pourquoi il y a deux pas par contact. Sur une copie locale, ne change que les pas, sans changer l’ambiance. Si Studio est disponible, compare bois, béton et saut à deux clients. Distingue clairement observations, hypothèses et tests non exécutés. Ne publie rien.

Autre exemple, sans accès à un jeu :

> À partir de skills/rbx-chemins/SKILL.md, écris un test minimal où un agent avance en cercle sans se rapprocher du jalon. Explique quand réinitialiser Progress. Je veux une simulation hors moteur, pas un accès à mon compte.

## Copier uniquement ce dont tu as besoin

Depuis la racine du dépôt extrait, avec Python 3.9 ou plus récent. Sous Windows, remplace `python` par `py -3` si nécessaire ; sur macOS/Linux, par `python3`. Aucun paquet à télécharger.

```sh
python tools/bible.py list
python tools/bible.py list materiau
python tools/bible.py show rbx-pas
python tools/bible.py check
python tools/bible.py install rbx-pas rbx-ik --dest "../kit-studio"
python tools/bible.py install rbx-pas rbx-ik --dest "../kit-studio" --apply
```

La première commande install prévisualise. La seconde crée deux dossiers sous kit-studio ; elle refuse une fiche inconnue ou déjà présente avant le début des copies. S’il y a une erreur système pendant une copie, vérifie les dossiers déjà écrits. Aucun chemin d’agent n’est présumé, aucun compte connecté. Pour un outil compatible, désigne son dossier de compétences de projet à la place du dossier d’essai, après vérification de sa convention et des droits d’accès. Recharge le projet si nécessaire. Pour revenir en arrière, retire uniquement les dossiers que tu viens d’ajouter.

## Combiner sans créer trois auteurs du même code

| Projet | Ordre de lecture | Point de contrôle |
| :-- | :-- | :-- |
| Coopération au camp | rbx-camp → rbx-remotes → rbx-multi | Deux clients ne consomment pas deux kits sur une seule case. |
| Personnage qui marche | rbx-animation → rbx-ik → rbx-pas | Un témoin voit le geste ; un seul son par appui. |
| Ville vivante | rbx-pont → rbx-chemins → rbx-garde → rbx-stream | Le passage est valide avant de corriger les choix des PNJ. |
| Sortie mobile | rbx-menu → rbx-accessibilite → rbx-mobile → rbx-profil | Joignable au pouce, compréhensible sans son, mesuré sur appareil. |
| Rétention | rbx-accueil → rbx-parcours → rbx-retour | Séparer réussite immédiate, revanche et retour le lendemain. |

Confie les revues à plusieurs personnes si nécessaire, mais choisis un seul intégrateur pour une même ressource. Ne fournis ni cookie, ni jeton, ni données de joueurs. Ne confonds pas autorisation de modifier une copie et autorisation de publier.

**Fiche de restitution à demander :** état initial reproductible · fichiers touchés · plus petit changement suffisant · tests réellement exécutés et résultats · tests restants · point de retour.
