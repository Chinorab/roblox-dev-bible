---
name: rbx-pluie
description: "Ajouter des précipitations locales crédibles avec détection de toit, éclaboussures et transition sonore."
---

# Garder la pluie hors des abris

> « La pluie traverse le toit des maisons et s’arrête brutalement à la porte. »

## Intervention

1. Fais répliquer seulement l’état météo. Sur chaque client, limite les émetteurs à un petit quadrillage centré autour de la caméra et non à toute la carte.
2. Pour chaque colonne, sonde le trajet inverse des gouttes vers le ciel. Exclus le personnage et les accessoires météo. Avec du vent latéral, incline aussi la sonde. Répartis les sondes entre plusieurs images.
3. Sous abri, coupe uniquement les colonnes obstruées. Contrôle les gouttes déjà vivantes lors d’un changement brutal de lieu ; réserve les éclaboussures aux sols exposés et visibles.
4. Fais varier progressivement le son extérieur en fonction de la proportion de colonnes dégagées. En mode allégé, supprime les éclaboussures avant la couche principale.

**Piège :** Un unique rayon au-dessus du joueur fait disparaître la météo de toute la rue dès qu’il entre.

## Preuve attendue

Arrête-toi à moitié sous un auvent, puis traverse une porte en diagonale. Vérifie l’absence de gouttes intérieures et la continuité de la pluie extérieure, caméra tournée vers la porte.

## Ressources

- [Roblox · particle-emitters](https://create.roblox.com/docs/effects/particle-emitters)
- [Roblox · raycasting](https://create.roblox.com/docs/workspace/raycasting)
- [Roblox · global-wind](https://create.roblox.com/docs/environment/global-wind)
- [Vidéo Roblox · 6:16](https://www.youtube.com/watch?v=awH9TlwM6d4&t=376s)
