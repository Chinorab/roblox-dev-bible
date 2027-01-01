---
name: rbx-garde
description: "Créer une machine à états de patrouille, enquête et retour, sans oscillations rapides entre deux cibles."
---

# Un PNJ qui sait renoncer

> « Le gardien change constamment de direction quand deux joueurs passent. »

## Intervention

1. Écris une table d’états Patrouille, Observation, Recherche et Retour. Pour chacun, distingue entrée, mise à jour et sortie. Un seul état envoie des ordres au moteur de déplacement.
2. Côté serveur, choisis une cible parmi les joueurs admissibles avec visibilité confirmée. Scanne à fréquence bornée, étalée entre PNJ. Conserve la cible jusqu’à perte durable ou avantage net d’une autre.
3. Lors d’une occultation, mémorise uniquement la dernière position observée. Inspecte-la pendant un délai fini puis rejoins la patrouille si rien ne revient.
4. Au changement d’état, invalide les tâches de l’ancien état, débranche le trajet et conserve une trace courte du motif de transition.

**Piège :** Une entrée relancée à chaque tick réinitialise le délai de recherche et empêche le retour.

## Preuve attendue

Fais croiser deux joueurs, masque la cible puis fais-la quitter la partie. Le PNJ doit rejoindre sa ronde sans suivre une position inconnue ni multiplier les ordres concurrents.

## Ressources

- [Roblox · pathfinding](https://create.roblox.com/docs/characters/pathfinding)
- [Roblox · raycasting](https://create.roblox.com/docs/workspace/raycasting)
- [Vidéo Roblox · 1:14](https://www.youtube.com/watch?v=nlVpAZEkxgo&t=74s)
