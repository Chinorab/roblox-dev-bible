---
name: rbx-chemins
description: "Réparer un PNJ qui tourne en rond, se bloque devant une porte ou suit un ancien chemin."
---

# Sortir un bot d’une boucle

> « Mes bots marchent mais ne quittent jamais leur zone. »

## Intervention

1. Affiche le maillage de navigation et compare AgentRadius, AgentHeight et AgentCanJump à la géométrie. Vérifie d’abord que l’objectif est atteignable sans obstacle dynamique.
2. Exécute ComputeAsync sous pcall et vérifie Path.Status. Numérote chaque calcul, écarte les résultats périmés et suis les waypoints en respectant Jump.
3. Sur Path.Blocked, recalcule seulement si l’obstacle est au niveau ou en avant du prochain jalon. Débranche le suivi précédent ; n’accepte qu’un contrôleur de mouvement par bot.
4. À chaque nouveau jalon, crée `Progress(os.clock(), distance, 0.5, 2)`. Échantillonne la distance restante au même jalon. Si le module signale une stagnation, essaie un détour puis un autre but après deux échecs. Suspends le contrôle lors d’une attente intentionnelle.
5. Échelonne les calculs entre agents ; replanifie sur événement utile plutôt qu’à chaque image.

**Piège :** Un bot peut parcourir 20 studs en cercle sans se rapprocher du but ; mesurer la vitesse seule masque le problème.

## Preuve attendue

Bloque la porte devant puis derrière l’agent. Attends un détour uniquement dans le premier cas. Journalise destination, jalon, délai et motif quand aucune issue n’est disponible.

## Ressources

- [Roblox · pathfinding](https://create.roblox.com/docs/characters/pathfinding)
- [Roblox · Path](https://create.roblox.com/docs/reference/engine/classes/Path)
- [Module Luau à adapter](scripts/Progress.luau)
