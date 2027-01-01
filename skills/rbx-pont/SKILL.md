---
name: rbx-pont
description: "Réparer les collisions de garde-corps, distinguer géométrie visible et volume physique, préserver le passage des PNJ."
---

# Fermer les brèches d’un pont

> « On traverse les barrières mais on bute sur une bordure invisible. »

## Intervention

1. Inspecte les deux extrémités, les raccords et le dessous. Affiche les volumes de collision et la navigation. Distingue les pièces de décor, le tablier et les limites physiques.
2. Sur un pont fixe, aligne des blocs simples ancrés sur les rambardes ; teste-les en couleur avant de les rendre transparents. Sur un pont mobile, rattache-les à l’assemblage sans l’ancrer.
3. Vérifie CanCollide et la matrice des groupes utilisés par avatars et PNJ. Désactive seulement les collisions décoratives redondantes. Si les rayons doivent ignorer ces volumes solides, utilise les filtres de raycast adaptés.
4. Conserve les ouvertures et une largeur utile compatible avec le rayon des agents. Ajuste le raccord qui accroche un épaulement plutôt que de fermer le pont par un mur entier.

**Piège :** CanTouch gère les événements de contact, pas le blocage physique.

## Preuve attendue

Marche puis cours en diagonale contre chaque joint, saute près des extrémités et envoie un PNJ dans les deux sens. Fournis une vue de dessus avec les volumes encore visibles.

## Ressources

- [Roblox · collisions](https://create.roblox.com/docs/workspace/collisions)
- [Roblox · pathfinding](https://create.roblox.com/docs/characters/pathfinding)
