---
name: rbx-spawn
description: "Sélectionner un point d’apparition libre et relié à la zone jouable pour joueurs et bots."
---

# Répartir les réapparitions

> « Les deux équipes arrivent parfois dans une impasse. »

## Intervention

1. Place des repères invisibles sans collision. Prévalide au serveur leur hauteur libre, support et connexion à un objectif avec les dimensions de chaque type d’avatar.
2. À chaque apparition, élimine les repères occupés ou réservés. Pour chaque candidat restant, mesure la distance à l’adversaire le plus proche et teste l’exposition depuis plusieurs adversaires.
3. Adapte les observations à `Select(sites, minimum)`. Mélange les ex æquo avant classement si besoin. Quand aucun candidat n’est admissible, reporte brièvement puis utilise une zone de repli auditée, jamais la première case par défaut.
4. Réserve le repère sélectionné avant d’attendre le chargement du personnage. Affecte une expiration et libère la réservation en cas de départ.

**Piège :** Un SpawnLocation Enabled laissé hors du système peut réintroduire un départ interdit.

## Preuve attendue

Teste une carte vide, deux retours simultanés et une porte fermée. Note les choix et les raisons de rejet ; ni superposition, ni repère sans issue.

## Ressources

- [Roblox · pathfinding](https://create.roblox.com/docs/characters/pathfinding)
- [Roblox · raycasting](https://create.roblox.com/docs/workspace/raycasting)
- [Roblox · SpawnLocation](https://create.roblox.com/docs/reference/engine/classes/SpawnLocation)
- [Vidéo Roblox · 1:27](https://www.youtube.com/watch?v=fGaiAvh7Q-4&t=87s)
- [Module Luau à adapter](scripts/Select.luau)
