---
name: rbx-accessibilite
description: "Rendre les signaux lisibles sans son, sans couleur seule et avec mouvement réduit, texte agrandi ou transparence réduite."
---

# Adapter le rendu aux préférences

> « Quand le son est coupé, on ne sait plus que le pont va s’ouvrir. »

## Intervention

1. Inventorie chaque information indispensable. Donne au signal sonore une contrepartie visuelle et associe un pictogramme ou un mot à chaque état coloré.
2. Sur le client, lis GuiService.ReducedMotionEnabled, PreferredTransparency et PreferredTextSize puis écoute leurs changements. Conserve les valeurs de design de départ pour recalculer la transparence sans cumul.
3. Remplace les grands déplacements par une transition immédiate en mouvement réduit. Exécute la même logique de fin même si aucun tween ne joue.
4. Teste les textes longs avec retour à la ligne et hauteur automatique. Évite TextScaled sur les paragraphes censés suivre la taille préférée ; déplace les commandes au lieu de les réduire à l’illisible.

**Piège :** Une animation qui pilote elle-même l’action peut rendre un bouton inactif en mode réduit.

## Preuve attendue

Sans son, en niveaux de gris et au plus grand texte, un testeur doit pouvoir identifier l’état du pont et la prochaine action. Change les préférences pendant la transition, puis restaure-les.

## Ressources

- [Roblox · accessibility](https://create.roblox.com/docs/production/publishing/accessibility)
- [Roblox · size-modifiers](https://create.roblox.com/docs/ui/size-modifiers)
