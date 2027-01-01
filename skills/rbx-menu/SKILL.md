---
name: rbx-menu
description: "Refondre un menu responsive, éviter les chevauchements et garder les réglages accessibles au tactile et à la manette."
---

# Faire tenir le salon sur un petit écran

> « Le panneau des bots passe sous le bandeau du joueur. »

## Intervention

1. Cartographie un écran réel et note l’ordre de lecture. Réserve des régions distinctes : navigation, contenu, pied. Respecte les zones sûres de ScreenGui ; le fond décoratif peut être séparé des commandes interactives.
2. Place les options dans un UIListLayout avec UIPadding. Réserve le pied hors du défilement. Si la hauteur utile manque, active AutomaticCanvasSize sur l’axe vertical d’un ScrollingFrame et vérifie la dernière ligne.
3. Quand les largeurs minimales des colonnes dépassent la place, remplace l’aperçu secondaire par un volet ouvrable. Garde un état partagé entre variantes sans réinitialiser les choix au redimensionnement.
4. Relie GuiButton.Activated, définis la sélection initiale et rends le focus au bouton appelant à la fermeture. Pour un volet modal, bloque aussi les interactions sous-jacentes.

**Piège :** Augmenter ZIndex décide quelle option disparaît ; cela ne réserve pas de place.

## Preuve attendue

Capture volet ouvert et fermé en 390×844, 844×390 et 1594×608 avec libellés allongés. Atteins la dernière option sans souris et vérifie que Valider reste utilisable.

## Ressources

- [Roblox · on-screen-containers](https://create.roblox.com/docs/ui/on-screen-containers)
- [Roblox · list-flex-layouts](https://create.roblox.com/docs/ui/list-flex-layouts)
- [Roblox · scrolling-frames](https://create.roblox.com/docs/ui/scrolling-frames)
- [Roblox · buttons](https://create.roblox.com/docs/ui/buttons)
