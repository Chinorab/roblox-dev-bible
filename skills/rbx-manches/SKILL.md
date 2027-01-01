---
name: rbx-manches
description: "Gérer la fin de manche, les égalités, le score, une revanche et la synchronisation du podium."
---

# Clore une partie sans double victoire

> « Affiche la bonne équipe à la fin, même sur une égalité. »

## Intervention

1. Construis le cycle serveur Attente → Partie → Résultats → Attente. Numérote les manches, fixe une échéance serveur et affiche le temps restant avec Workspace:GetServerTimeNow().
2. Sérialise la fin par un contrôle du numéro et de la phase. Ferme les scores avant toute attente. Définis la priorité des points à la limite du temps.
3. Passe une table identifiant → score au module Result. Convertis winner, tie et empty vers victoire, égalité et manche annulée. Sépare les noms affichés des clés de classement.
4. Diffuse le résultat figé aux clients, y compris à l’arrivée tardive. À la revanche, invalide les anciens timers et nettoie le podium avant de réinitialiser les points.

**Piège :** Un tableau de scores encore mutable peut changer après l’annonce si un joueur quitte.

## Preuve attendue

Teste zéro participant, deux équipes à 7, puis 8 contre 7. Fais arriver une fin par chrono et par score simultanément ; attends un seul podium et une seule attribution.

## Ressources

- [Roblox · remote](https://create.roblox.com/docs/scripting/events/remote)
- [Roblox · Workspace](https://create.roblox.com/docs/reference/engine/classes/Workspace)
- [Module Luau à adapter](scripts/Result.luau)
