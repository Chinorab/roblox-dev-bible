---
name: rbx-entrees
description: "Unifier clavier, tactile et manette avec InputContext, InputAction et InputBinding sans déclenchement doublé."
---

# Une action, plusieurs appareils

> « Ouvrir le sac sur téléphone et manette sans activer le saut. »

## Intervention

1. Dresse la table intention → contexte → liaison. Distingue action ponctuelle, maintien et valeur directionnelle. Vérifie les contrôles réservés et l’entrée dans une zone de texte.
2. Dans le système d’actions, crée une InputAction par intention, attachée à son InputContext, puis ses InputBinding. Raccorde le bouton tactile à la même intention ; retire l’ancien écouteur seulement après comparaison.
3. Lors de l’ouverture du sac, suspends les actions incompatibles et réinitialise les maintiens actifs. À la fermeture ou à la perte de focus, rétablis explicitement le contexte attendu.
4. Affiche une aide correspondant au périphérique préféré ; mets-la à jour sans recréer les connexions. Les actions modifiant le monde passent toujours par le serveur.

**Piège :** Un appareil tactile peut aussi recevoir clavier et manette : ne fige pas le mode à la connexion.

## Preuve attendue

Maintiens la course puis ouvre le sac, relâche, change de périphérique et ferme. Attends zéro course bloquée et un seul changement d’état par activation.

## Ressources

- [Roblox · input-action-system](https://create.roblox.com/docs/input/input-action-system)
- [Roblox · controller-emulator](https://create.roblox.com/docs/studio/controller-emulator)
- [Vidéo Roblox · 2:38](https://www.youtube.com/watch?v=Fg-Ksoa7b-s&t=158s)
