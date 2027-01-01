---
name: rbx-import
description: "Diagnostiquer échelle, pivot, textures et pièces mobiles d’un modèle 3D avant import définitif."
---

# Contrôler un modèle Blender dans Studio

> « Une charnière pivote autour du centre du bâtiment après import. »

## Intervention

1. Définis dimensions cibles en studs et une pièce de référence mesurable. Sur une copie Blender, sépare éléments fixes et articulés, nomme les objets et vérifie les normales ainsi que les transformations.
2. Place les origines sur les axes utiles. Exporte dans un format pris en charge puis inspecte l’arborescence et l’échelle dans l’aperçu Studio sans publier. Vérifie qu’une fusion automatique n’a pas supprimé les pièces mobiles.
3. Dans une place de test, mesure les dimensions et compare les matériaux sous deux éclairages. Vérifie UV, couleur, normales et rugosité. Corrige l’échelle à une seule étape du pipeline.
4. Vérifie le pivot importé et les attaches de rotation dans Studio. Utilise des collisions simplifiées ; garde le modèle précédent jusqu’à validation de l’animation complète et des droits d’utilisation.

**Piège :** Une origine Blender n’est pas à elle seule une liaison physique dans Studio.

## Preuve attendue

Livre dimensions attendues et obtenues, vue de face, profil et rotation à mi-course. Une porte ouverte doit libérer le passage sans déplacer le chambranle.

## Ressources

- [Roblox · export-requirements](https://create.roblox.com/docs/art/modeling/export-requirements)
- [Roblox · importer](https://create.roblox.com/docs/studio/importer)
- [Roblox · surface-appearance](https://create.roblox.com/docs/art/modeling/surface-appearance)
