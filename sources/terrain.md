# Laboratoire · Le camp de l’autre côté du pont

**Mission** : un nouveau joueur traverse un pont, choisit une parcelle et monte sa tente pendant qu’un autre joueur essaie de s’installer au même endroit. On vérifie à la fois la clarté du jeu et la cohérence du serveur. Aucun achat ni déploiement nécessaire.

L’[exemple de tente](../examples/camp/) couvre la pose sur une Baseplate. Le pont, les sons, les personnages et les effets ci-dessous sont des exercices à construire, pas des fonctionnalités préinstallées.

## Un trajet, neuf vérifications

| Situation | Travail à faire | Preuve recherchée |
|---|---|---|
| Première apparition | [Personnage](../skills/rbx-animation/SKILL.md) et [posture](../skills/rbx-ik/SKILL.md) | Après une réapparition, les appuis ne glissent pas, la pose ne se joue pas deux fois et l’animation reste visible du second client. |
| Communication | [Chat vocal](../skills/rbx-voix/SKILL.md) | Tester d’abord sans micro : les indications de pose restent suffisantes. Vérifier la voix séparément avec deux comptes éligibles et consentants. |
| Lecture de la carte | [Prototypage](../skills/rbx-carte/SKILL.md) | Sans flèche permanente, un testeur repère la sortie du pont et le camp. Noter où il fait demi-tour. |
| Montage de la tente | [Placement](../skills/rbx-camp/SKILL.md) | Montrer l’emplacement proposé et le motif d’un refus. Deux joueurs valident la même case : une seule tente apparaît, le second conserve son kit. |
| Sensibilité | [Commandes](../skills/rbx-entrees/SKILL.md) et [caméra](../skills/rbx-camera/SKILL.md) | Réduire la sensibilité puis revenir à la valeur initiale. La rotation redevient identique sans modifier le défilement des menus. |
| Effets visuels | [VFX](../skills/rbx-vfx/SKILL.md) | Un seul effet à la validation serveur, aucun en cas de refus. Tester dix poses dans des sessions distinctes. |
| Vent | [Mixage](../skills/rbx-mix/SKILL.md) | Baisser le vent sans toucher aux autres sons. Les pas et le signal de confirmation restent audibles. |
| Pas | [Contacts](../skills/rbx-pas/SKILL.md) | Écouter la transition de la terre au bois du pont, puis au métal. Aucun double son ni pas pendant un saut. |
| Barrières | [Collisions](../skills/rbx-pont/SKILL.md) | Longer les deux côtés, tester les jonctions de biais et traverser au centre. Les bords bloquent ; la voie reste libre. |

## Tester le conflit de placement

1. Dans une copie, préparer les deux clients comme indiqué dans l’exemple. Placer les personnages de part et d’autre d’une même case libre, à portée et hors de l’emprise.
2. Confirmer presque en même temps. Photographier ou relever le message de chaque client et compter les tentes côté serveur. Un aperçu visuel favorable ne constitue pas une réservation.
3. Déconnecter le gagnant : dans ce laboratoire, la case se libère. L’autre client doit pouvoir réessayer. Pour conserver le camp après déconnexion, définir au préalable une politique de propriété et de sauvegarde.
4. Si l’essai échoue, relever le premier désaccord entre l’aperçu, la requête et l’état serveur. Utiliser [le diagnostic multijoueur](../skills/rbx-multi/SKILL.md) avant de corriger les effets.

**Fiche à remplir** : version · appareil · nombre de clients · situation · attendu · observé · première divergence · correction · résultat après nouvel essai.
