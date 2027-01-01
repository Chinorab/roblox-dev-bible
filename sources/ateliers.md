# Ateliers vidéo

Chaque lien ouvre le passage étudié, pas simplement le début du tutoriel. Les repères proviennent des sous-titres et peuvent décaler de quelques secondes. Les tests sont des exercices originaux, pas des résultats mesurés. Vérifier la disponibilité des fonctions dans sa version de Studio.

## 01 · Un contact, un bruit

[How to make natural sounds on Roblox · 1:27](https://www.youtube.com/watch?v=B3bZHRfnwdo&t=87s)  ·  [Fiche pas](../skills/rbx-pas/SKILL.md)  ·  [API AnimationTrack](https://create.roblox.com/docs/reference/engine/classes/AnimationTrack)

Faire partir le son au contact du pied, pas à intervalles fixes. Pour une animation non modifiable, conserver les instants de contact dans une table par piste.

**Essai dans Studio.** Traverser bois, métal puis neige et sauter. On doit entendre trois timbres, aucun pas en l’air et aucun doublon au retour au sol.

## 02 · Jambes R15 sans glissement

[How to Make A Simple R15 Rig with IK Legs In Blender · 9:31](https://www.youtube.com/watch?v=N7n1xb3ucGU&t=571s)  ·  [Fiche ik](../skills/rbx-ik/SKILL.md)  ·  [API IKControl](https://create.roblox.com/docs/reference/engine/classes/IKControl)

Dans Blender, séparer la cible du pied et la direction du genou. Le contrôle ne doit pas introduire une nouvelle articulation dans le squelette exporté.

**Essai dans Studio.** Déplacer le bassin au-dessus de deux appuis fixes. Sur l’animation réimportée, les genoux ne se retournent pas.

## 03 · Un monde sans bord visible

[How to create infinite worlds on Roblox · 3:31](https://www.youtube.com/watch?v=QYpRCc1zBlI&t=211s)  ·  [Fiche stream](../skills/rbx-stream/SKILL.md)  ·  [API PVInstance](https://create.roblox.com/docs/reference/engine/classes/PVInstance)

Boucler une zone finie en reportant le dépassement sur le bord opposé. Conserver l’orientation et la vitesse au passage.

**Essai dans Studio.** Traverser la jonction en diagonale puis à reculons. Vérifier les traces, la caméra et le second joueur, pas seulement la position.

## 04 · Composer une scène 2,5D

[How to make a 2.5D game on Roblox · 5:02](https://www.youtube.com/watch?v=FsLTH64iWPw&t=302s)  ·  [Fiche camera](../skills/rbx-camera/SKILL.md)  ·  [API Camera](https://create.roblox.com/docs/reference/engine/classes/Camera)

Distinguer le plan jouable des plans d’habillage. La profondeur se lit par la netteté, le contraste et le déplacement relatif du décor.

**Essai dans Studio.** Sur deux formats d’écran, traverser l’avant-plan. Le personnage reste lisible et le décor ne gêne pas les collisions.

## 05 · Fiabiliser le transfert Blender

[Useful Plugins and Tools for Roblox Animations in Blender · 7:28](https://www.youtube.com/watch?v=kM1bDKESdvM&t=448s)  ·  [Fiche import](../skills/rbx-import/SKILL.md)  ·  [API Accessory](https://create.roblox.com/docs/reference/engine/classes/Accessory)

Tester la chaîne d’import sur un mannequin minimal avant le personnage complet. Les accessoires sont un contrôle à part entière.

**Essai dans Studio.** Importer le même avatar avec puis sans un accessoire. Localiser la première étape où son orientation diverge.

## 06 · Prototyper une interaction coopérative

[Roblox made a friendslop template · 8:32](https://www.youtube.com/watch?v=2XP882xARSQ&t=512s)  ·  [Fiche camp](../skills/rbx-camp/SKILL.md)  ·  [API BindableEvent](https://create.roblox.com/docs/reference/engine/classes/BindableEvent)

Séparer le déclencheur du mécanisme et l’effet visible. La même entrée peut alors commander une porte ou une lampe.

**Essai dans Studio.** Faire intervenir deux joueurs presque simultanément : une seule transition est retenue et chacun voit le même résultat.

## 07 · Exporter le mouvement, pas les contraintes

[How to Start Making Roblox Animations in Blender · 3:06](https://www.youtube.com/watch?v=4BDNkXHGBG0&t=186s)  ·  [Fiche animation](../skills/rbx-animation/SKILL.md)  ·  [API Animator](https://create.roblox.com/docs/reference/engine/classes/Animator)

Calculer les poses finales sur les articulations exportables avant de retirer les contrôles du rig de travail.

**Essai dans Studio.** Dans une copie, désactiver les contraintes après cuisson. Comparer les contacts des pieds aux mêmes images clés.

## 08 · Faire tomber la pluie au bon endroit

[How to add rain to Roblox games · 6:48](https://www.youtube.com/watch?v=awH9TlwM6d4&t=408s)  ·  [Fiche pluie](../skills/rbx-pluie/SKILL.md)  ·  [API ParticleEmitter](https://create.roblox.com/docs/reference/engine/classes/ParticleEmitter)

Estimer la hauteur disponible sous un toit en tenant compte de la direction de la pluie. Les éclaboussures appartiennent à la surface touchée.

**Essai dans Studio.** Marcher sous un auvent puis sortir. Vérifier les bords par vent latéral et l’absence de gouttes à l’intérieur.

## 09 · Construire par paramètres

[How Procedural Models work on Roblox · 11:56](https://www.youtube.com/watch?v=gu1iPJmyMgA&t=716s)  ·  [Fiche import](../skills/rbx-import/SKILL.md)  ·  [API Model](https://create.roblox.com/docs/reference/engine/classes/Model)

Conserver les dimensions et les répétitions comme paramètres de conception plutôt que dupliquer les corrections géométriques.

**Essai dans Studio.** Changer la largeur de trois variantes et contrôler l’alignement des raccords ainsi que la collision.

## 10 · Protéger les articulations d’un avatar

[Set up joints for the new advanced Avatars on Roblox · 7:14](https://www.youtube.com/watch?v=nmJtH4a5xPQ&t=434s)  ·  [Fiche ik](../skills/rbx-ik/SKILL.md)  ·  [API Bone](https://create.roblox.com/docs/reference/engine/classes/Bone)

Contrôler la hiérarchie et l’objet actif avant toute fusion dans Blender. Les données faciales peuvent se perdre lors de cette étape.

**Essai dans Studio.** Comparer une rotation de clavicule et une expression avant et après export sur un modèle de test.

## 11 · Séparer simulation et présentation

[How to start using Server Authority on Roblox · 1:32](https://www.youtube.com/watch?v=-DJy_CfK2Vk&t=92s)  ·  [Fiche multi](../skills/rbx-multi/SKILL.md)  ·  [API RunService](https://create.roblox.com/docs/reference/engine/classes/RunService)

Sur un projet compatible avec la simulation autoritaire, distinguer la règle de consommation du carburant de la jauge et des effets. Vérifier les fonctionnalités disponibles dans Studio.

**Essai dans Studio.** Avec latence, épuiser le réservoir. L’effet disparaît quand la simulation le décide, sans se rejouer à chaque correction.

## 12 · Caméra vue du dessus

[How to make a top down camera system (MOBAs, RTS) on Roblox · 5:17](https://www.youtube.com/watch?v=qx7T7EDPqPA&t=317s)  ·  [Fiche camera](../skills/rbx-camera/SKILL.md)  ·  [API Camera](https://create.roblox.com/docs/reference/engine/classes/Camera)

Donner à la caméra un cycle activation, rotation et restitution. Les boutons tactiles et les touches déclenchent la même action.

**Essai dans Studio.** Entrer deux fois en mode tactique, tourner puis sortir. Aucune commande ne reste active sur la caméra normale.

## 13 · Dialogues faciles à modifier

[How to build a simple dialog system on Roblox · 4:34](https://www.youtube.com/watch?v=oemMqSgj7pw&t=274s)  ·  [Fiche dialogue](../skills/rbx-dialogue/SKILL.md)  ·  [API TextLabel](https://create.roblox.com/docs/reference/engine/classes/TextLabel)

Séparer les répliques, le rythme d’affichage et les animations. Une préférence de lecture ne doit pas réécrire les dialogues.

**Essai dans Studio.** Accélérer une phrase puis fermer le dialogue au milieu. Le texte précédent ne réapparaît pas à la réouverture.

## 14 · Prévoir les corrections réseau

[How Server Authority works on Roblox · 10:56](https://www.youtube.com/watch?v=hb14MxhZiOU&t=656s)  ·  [Fiche multi](../skills/rbx-multi/SKILL.md)  ·  [API RunService](https://create.roblox.com/docs/reference/engine/classes/RunService)

Distinguer la réaction locale immédiate de la décision qui fait foi. Un mouvement anticipé peut être corrigé sans redonner sa récompense.

**Essai dans Studio.** Comparer la même action sur deux clients avec latence. Observer les écarts de position puis leur résorption.

## 15 · Réimporter une porte sans la casser

[How to not hate editing your 3D models on Roblox · 2:32](https://www.youtube.com/watch?v=uElRpN1ZQ-4&t=152s)  ·  [Fiche import](../skills/rbx-import/SKILL.md)  ·  [API MeshPart](https://create.roblox.com/docs/reference/engine/classes/MeshPart)

Conserver la configuration d’import et des noms stables. Séparer la géométrie des contrôleurs et contraintes ajoutés dans Studio.

**Essai dans Studio.** Réimporter une porte redimensionnée dans une copie. Vérifier pivot, poignée, ancrages et ouverture.

## 16 · Tester après la montée en température

[Hardware Testing Guide · 7:15](https://www.youtube.com/watch?v=m6zSJpk6neU&t=435s)  ·  [Fiche mobile](../skills/rbx-mobile/SKILL.md)  ·  [API Stats](https://create.roblox.com/docs/reference/engine/classes/Stats)

Une minute sur un téléphone froid n’indique pas la performance d’une session longue. Rejouer le même parcours sur appareil réel.

**Essai dans Studio.** Mesurer les temps de trame au début puis au bout de quinze minutes, avec le même niveau graphique.

## 17 · Un verbe par commande

[How the Input Action System works on Roblox · 1:50](https://www.youtube.com/watch?v=Fg-Ksoa7b-s&t=110s)  ·  [Fiche entrees](../skills/rbx-entrees/SKILL.md)  ·  [API InputAction](https://create.roblox.com/docs/reference/engine/classes/InputAction)

Rassembler clavier, manette et tactile autour d’une intention. Activer les commandes par contexte pour éviter deux actions simultanées.

**Essai dans Studio.** En ouvrant le menu pendant un déplacement, vérifier que valider un bouton ne déclenche pas aussi un saut.

## 18 · Un garde qui sait abandonner

[How to make guard NPCs using a state machine · 1:37](https://www.youtube.com/watch?v=nlVpAZEkxgo&t=97s)  ·  [Fiche garde](../skills/rbx-garde/SKILL.md)  ·  [API PathfindingService](https://create.roblox.com/docs/reference/engine/classes/PathfindingService)

Donner à chaque état une entrée, une sortie et des conditions de transition. Ne pas recalculer la patrouille à chaque image.

**Essai dans Studio.** Faire disparaître la cible au coin d’un mur. Le garde finit sa recherche et repart sans tourner en rond.

## 19 · Penser aux clients incomplets

[How client-server architecture works on Roblox · 4:49](https://www.youtube.com/watch?v=ougjxNrDvQo&t=289s)  ·  [Fiche stream](../skills/rbx-stream/SKILL.md)  ·  [API Workspace](https://create.roblox.com/docs/reference/engine/classes/Workspace)

Une zone que le serveur connaît peut être absente du client avec le streaming. Ne pas confondre absence locale et destruction.

**Essai dans Studio.** Faire rejoindre un second joueur loin du premier, puis rapprocher les deux. Les objets deviennent utilisables sans attente infinie.

## 20 · Distinguer silhouette et détail

[Manage level of detail settings on Roblox · 3:13](https://www.youtube.com/watch?v=Wwj8EkMWFhI&t=193s)  ·  [Fiche stream](../skills/rbx-stream/SKILL.md)  ·  [API Model](https://create.roblox.com/docs/reference/engine/classes/Model)

Réserver les silhouettes lointaines aux repères utiles. Les accessoires minuscules n’ont pas besoin du même niveau de détail.

**Essai dans Studio.** Observer le trajet dans les deux sens : le point de destination reste identifiable avant le chargement des petits objets.

## 21 · Équilibrer une arène par le temps

[How to design a 3-lane FPS map on Roblox · 1:56](https://www.youtube.com/watch?v=fGaiAvh7Q-4&t=116s)  ·  [Fiche carte](../skills/rbx-carte/SKILL.md)  ·  [API SpawnLocation](https://create.roblox.com/docs/reference/engine/classes/SpawnLocation)

Une arène n’a pas besoin d’être symétrique. Mesurer le délai d’accès au centre depuis chaque côté avant de décorer.

**Essai dans Studio.** Faire cinq départs de chaque côté à vitesse égale. Comparer les médianes et refaire les essais avec la mobilité réelle.

## 22 · Kit de construction modulaire

[How to make an Asset Repository on Roblox · 0:54](https://www.youtube.com/watch?v=T8XuL1CPEQI&t=54s)  ·  [Fiche carte](../skills/rbx-carte/SKILL.md)  ·  [API Model](https://create.roblox.com/docs/reference/engine/classes/Model)

Ranger les modules par rôle : angle, ouverture, mur plein, couverture. Fixer un pas de grille et un pivot communs.

**Essai dans Studio.** Assembler un couloir puis remplacer une section par une porte sans déplacer les voisines.

## 23 · Éviter le saut de caméra

[How to manipulate the camera on Roblox · 3:23](https://www.youtube.com/watch?v=Iht0ddcLWFU&t=203s)  ·  [Fiche camera](../skills/rbx-camera/SKILL.md)  ·  [API Camera](https://create.roblox.com/docs/reference/engine/classes/Camera)

Préparer le retour au contrôleur normal avant la fin d’une transition. La dernière pose de la cinématique doit rejoindre la pose réellement attendue.

**Essai dans Studio.** Interrompre la transition par une réapparition. La caméra suit le nouveau personnage, sans rester scriptée.

## 24 · Réduire ce qui arrive au client

[Minimize client memory usage on Roblox · 8:19](https://www.youtube.com/watch?v=OCUZKJJR-TE&t=499s)  ·  [Fiche profil](../skills/rbx-profil/SKILL.md)  ·  [API ServerStorage](https://create.roblox.com/docs/reference/engine/classes/ServerStorage)

Distinguer les sons et modèles dont le client a immédiatement besoin des réserves qui peuvent rester sur le serveur.

**Essai dans Studio.** Comparer la mémoire du client avant et après déplacement du contenu non requis, puis contrôler la première utilisation.

## 25 · Organiser le code par fonctionnalité

[Code organization on Roblox · 5:08](https://www.youtube.com/watch?v=jLNgutvbALY&t=308s)  ·  [Fiche luau](../skills/rbx-luau/SKILL.md)  ·  [API ModuleScript](https://create.roblox.com/docs/reference/engine/classes/ModuleScript)

Réunir les éléments d’une fonctionnalité par responsabilité tout en conservant la frontière entre code public et décisions serveur.

**Essai dans Studio.** Retirer un module optionnel : l’inventaire et le cycle de manche doivent encore démarrer.

## 26 · Ordonner les dépendances

[Single vs Multi script architecture on Roblox · 8:27](https://www.youtube.com/watch?v=Yxh8IsUIsZk&t=507s)  ·  [Fiche luau](../skills/rbx-luau/SKILL.md)  ·  [API ModuleScript](https://create.roblox.com/docs/reference/engine/classes/ModuleScript)

Un point d’entrée unique ne résout pas une dépendance circulaire. Distinguer préparation des objets et démarrage des connexions.

**Essai dans Studio.** Initialiser les composants dans un autre ordre. Une dépendance absente produit une erreur claire, pas un blocage.

## 27 · Choisir le bon retour arrière

[How to version control on Roblox · 3:45](https://www.youtube.com/watch?v=sU9nTX0JFyY&t=225s)  ·  [Fiche versions](../skills/rbx-versions/SKILL.md)  ·  [API PackageLink](https://create.roblox.com/docs/reference/engine/classes/PackageLink)

Une version de lieu, un paquet partagé et un script ne se restaurent pas au même niveau. Identifier l’étendue avant tout remplacement.

**Essai dans Studio.** Dans une copie, restaurer une modification isolée et vérifier que les autres changements restent présents.

## 28 · Régler la lumière des particules

[How to polish your environment on Roblox · 11:19](https://www.youtube.com/watch?v=4kasDMSDvcQ&t=679s)  ·  [Fiche vfx](../skills/rbx-vfx/SKILL.md)  ·  [API ParticleEmitter](https://create.roblox.com/docs/reference/engine/classes/ParticleEmitter)

Travailler la couleur, la transparence et l’influence de la lumière avant de multiplier les particules.

**Essai dans Studio.** Comparer l’effet de jour et de nuit. Le motif reste lisible sans masquer la trajectoire.

## 29 · Distinguer fuite et pic mémoire

[How to find and fix memory leaks on Roblox · 4:22](https://www.youtube.com/watch?v=x1JgsC8c8VQ&t=262s)  ·  [Fiche session](../skills/rbx-session/SKILL.md)  ·  [API Stats](https://create.roblox.com/docs/reference/engine/classes/Stats)

Comparer les catégories du tas Luau à phase de jeu égale. Chercher les références qui survivent à la fin de chaque manche.

**Essai dans Studio.** Après dix manches, contrôler les tables de joueurs et les connexions. Une courbe en dents de scie seule ne prouve pas une fuite.

## 30 · Lisser une cible mobile

[How to use SmoothDamp for smooth UX on Roblox · 1:36](https://www.youtube.com/watch?v=RYzj4TjiMyE&t=96s)  ·  [Fiche menu](../skills/rbx-menu/SKILL.md)  ·  [API TweenService](https://create.roblox.com/docs/reference/engine/classes/TweenService)

Avec SmoothDamp, conserver la vitesse renvoyée entre deux images. La réinitialiser à chaque appel casse la continuité.

**Essai dans Studio.** Inverser brusquement la cible à 30 puis 60 images par seconde. Contrôler le retour et la stabilité finale.

## 31 · Passer du bloc au terrain

[How to customize lighting and edit terrain on Roblox · 7:26](https://www.youtube.com/watch?v=XgkmKxyRuWE&t=446s)  ·  [Fiche carte](../skills/rbx-carte/SKILL.md)  ·  [API Terrain](https://create.roblox.com/docs/reference/engine/classes/Terrain)

Préserver les dimensions utiles du prototype en tenant compte de la grille de voxels. La pente change le temps de parcours.

**Essai dans Studio.** Rejouer les sauts et traversées sur le terrain sculpté. Corriger le relief avant les matériaux.

## 32 · Accepter la perte seulement pour le transitoire

[Reliable vs Unreliable RemoteEvents on Roblox · 7:11](https://www.youtube.com/watch?v=n5uOVlCIUjI&t=431s)  ·  [Fiche remotes](../skills/rbx-remotes/SKILL.md)  ·  [API UnreliableRemoteEvent](https://create.roblox.com/docs/reference/engine/classes/UnreliableRemoteEvent)

Un indicateur de visée peut se remettre à jour au prochain échantillon. Un achat ou une fin de manche doit reposer sur un état serveur fiable.

**Essai dans Studio.** Interrompre le flux visuel. L’indicateur expire, le score reste juste et peut être resynchronisé.

## 33 · Choisir la bonne horloge

[How to work with time in Roblox development · 7:52](https://www.youtube.com/watch?v=VE56HDVNibI&t=472s)  ·  [Fiche manches](../skills/rbx-manches/SKILL.md)  ·  [API Workspace](https://create.roblox.com/docs/reference/engine/classes/Workspace)

La durée de vie du serveur ne permet pas de retrouver une échéance après reconnexion. Distinguer durée locale, instant partagé et date persistante.

**Essai dans Studio.** Se reconnecter sur un autre serveur pendant un délai. Vérifier que le compte à rebours converge vers la même échéance.

## 34 · Guider sans flèche permanente

[How to graybox on Roblox · 7:01](https://www.youtube.com/watch?v=T--CNfkfBBQ&t=421s)  ·  [Fiche carte](../skills/rbx-carte/SKILL.md)  ·  [API BasePart](https://create.roblox.com/docs/reference/engine/classes/BasePart)

Placer un repère distinctif après chaque décision importante, dès la phase de blocs gris. Les détails viennent après le test de lecture.

**Essai dans Studio.** Faire parcourir la zone à un novice sans expliquer la route. Noter le premier carrefour où il hésite.

## 35 · Trouver le premier état incorrect

[How to use Roblox Studio's debugger · 8:45](https://www.youtube.com/watch?v=yOmPc2g8tbY&t=525s)  ·  [Fiche debug](../skills/rbx-debug/SKILL.md)  ·  [API Script](https://create.roblox.com/docs/reference/engine/classes/Script)

Remonter la pile d’appels depuis l’effet visible et comparer les variables au dernier endroit où elles étaient justes.

**Essai dans Studio.** Poser un point d’arrêt conditionnel sur une seule manche. Identifier l’appel responsable plutôt que masquer son résultat.

## 36 · Partager une même direction d’interface

[How to style your UI on Roblox · 4:22](https://www.youtube.com/watch?v=_k1ea0OIKaU&t=262s)  ·  [Fiche menu](../skills/rbx-menu/SKILL.md)  ·  [API StyleSheet](https://create.roblox.com/docs/reference/engine/classes/StyleSheet)

Nommer les couleurs par fonction et centraliser les états. Changer un thème doit suffire pour modifier le salon et les réglages.

**Essai dans Studio.** Changer la couleur d’accent une seule fois. Observer aussi le survol, la sélection manette et les boutons désactivés.

## 37 · Mesurer le coût physique

[How to optimize performance on Roblox · 7:50](https://www.youtube.com/watch?v=VDO_amtWfDw&t=470s)  ·  [Fiche profil](../skills/rbx-profil/SKILL.md)  ·  [API BasePart](https://create.roblox.com/docs/reference/engine/classes/BasePart)

Identifier les objets réellement mobiles avant de toucher aux scripts. Le décor immobile n’a pas à être simulé en permanence.

**Essai dans Studio.** Sur une copie, ancrer le décor non interactif et refaire le parcours. Comparer la durée des étapes physiques.

## 38 · Lire les trames lentes

[How to use the MicroProfiler on Roblox · 2:19](https://www.youtube.com/watch?v=XLCZfGEm9tU&t=139s)  ·  [Fiche profil](../skills/rbx-profil/SKILL.md)  ·  [API RunService](https://create.roblox.com/docs/reference/engine/classes/RunService)

À 60 images par seconde, une trame dispose d’environ 16,7 ms. Étudier une trame lente dans le détail au lieu de se fier à une moyenne.

**Essai dans Studio.** Comparer deux captures du même trajet et isoler la section qui déborde. Modifier un seul facteur puis mesurer à nouveau.

## 39 · Lire la découverte sans promesse de viralité

[How the “Recommended for You” algorithm works on Roblox · 0:51](https://www.youtube.com/watch?v=K7jsk3bzmvE&t=51s)  ·  [Fiche retour](../skills/rbx-retour/SKILL.md)  ·  [API AnalyticsService](https://create.roblox.com/docs/reference/engine/classes/AnalyticsService)

Distinguer la sélection de candidats de leur classement. Ne pas mélanger le trafic publicitaire avec les joueurs arrivés depuis l’accueil.

**Essai dans Studio.** Pour deux versions d’une miniature, comparer des cohortes de même provenance puis leur engagement en jeu.

## 40 · Décorer sans brouiller les routes

[How to polish a 3-lane FPS map on Roblox · 9:43](https://www.youtube.com/watch?v=-Q9mg1hyqMY&t=583s)  ·  [Fiche carte](../skills/rbx-carte/SKILL.md)  ·  [API Model](https://create.roblox.com/docs/reference/engine/classes/Model)

Différencier les secteurs par les matériaux et des indices narratifs. Conserver les volumes de collision du prototype.

**Essai dans Studio.** Rejouer chaque trajet après la passe artistique. Isoler tout accessoire qui ralentit le joueur ou cache une bifurcation.
