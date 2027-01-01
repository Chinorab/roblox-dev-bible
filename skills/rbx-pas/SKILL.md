---
name: rbx-pas
description: "Synchroniser des bruits de pas avec les marqueurs d’animation et le matériau réellement foulé."
---

# Faire entendre le sol sous les pas

> « Quand je quitte le bois pour la pierre, le son doit changer au premier appui. »

## Intervention

1. Inspecte le contrôleur audio du personnage. Isole la boucle de course d’origine et la piste de marche active avant d’ajouter un son. Ne coupe pas les autres sons du personnage.
2. Dans l’éditeur, place le marqueur Step à chaque contact gauche et droit sur les pistes utilisées. Vérifie que le jeu charge bien la révision comportant les marqueurs.
3. Pour une banque classique de Sound, prépare sous un Attachment des clips autorisés nommés Wood, Concrete et Default. Charge une fois le module Step et conserve la connexion renvoyée par `Step(track, humanoid, bank)`, où bank est un dictionnaire et non un Folder.
4. Sur une transition marche/course, n’écoute que la piste dominante. Déconnecte l’ancienne avant le changement et au respawn. Pour des dalles étroites, remplace FloorMaterial par un court rayon sous le pied marqué, en excluant l’avatar.
5. Le module joue localement. Pour les autres avatars, installe un lecteur par personnage audible sur chaque client. Sur un nouveau graphe AudioPlayer, remplace uniquement le lecteur et vérifie le routage 3D.

**Piège :** La temporisation du module est locale à une piste ; elle ne supprime pas une seconde boucle indépendante.

## Preuve attendue

Marche bois → béton → sol inconnu ; attends trois timbres, dont le dernier de secours. Saute et change d’allure : zéro pas en l’air et pas de doublon. Vérifie séparément le son entendu par un témoin.

## Ressources

- [Roblox · events](https://create.roblox.com/docs/animation/events)
- [Roblox · objects](https://create.roblox.com/docs/sound/objects)
- [Roblox · objects](https://create.roblox.com/docs/audio/objects)
- [Roblox · Humanoid](https://create.roblox.com/docs/reference/engine/classes/Humanoid)
- [Vidéo Roblox · 0:00](https://www.youtube.com/watch?v=B3bZHRfnwdo&t=0s)
- [Module Luau à adapter](scripts/Step.luau)
