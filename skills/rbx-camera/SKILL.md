---
name: rbx-camera
description: "Créer une caméra de salon ou de transition et restaurer le contrôle après interruption, réapparition ou changement de vue."
---

# Rendre la caméra au bon avatar

> « Quand je quitte le salon, la caméra reste sur le mannequin. »

## Intervention

1. Sur le client, désigne un seul contrôleur actif. Sauvegarde CameraType, CameraSubject, FieldOfView et les paramètres de souris modifiés ; numérote les demandes de transition.
2. Pour le plan piloté, choisis Scriptable et calcule CFrame et Focus. Interpole en fonction du temps, par exemple avec `1 - math.exp(-8 * dt)`, pas avec un facteur fixe à chaque image.
3. À la fermeture, à la mort ou au remplacement de CurrentCamera, retire le callback de rendu et annule les interpolations de ce propriétaire. Ignore les fins de transition obsolètes.
4. Restaure la cible si elle existe toujours. Sinon, attends le Humanoid courant avec un délai borné et revérifie le propriétaire de la caméra avant de rendre le contrôle.

**Piège :** Un CameraSubject sauvegardé peut viser le personnage détruit à la vie précédente.

## Preuve attendue

Alterne salon et jeu dix fois, dont une mort pendant le fondu. Compare 30 et 60 images/s : durée similaire, aucune ancienne liaison et champ de vision restauré.

## Ressources

- [Roblox · camera](https://create.roblox.com/docs/workspace/camera)
- [Roblox · Camera](https://create.roblox.com/docs/reference/engine/classes/Camera)
