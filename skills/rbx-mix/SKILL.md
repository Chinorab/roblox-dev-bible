---
name: rbx-mix
description: "Corriger un vent trop fort, des impacts fatigants ou une lecture doublée sans changer le reste du mix."
---

# Séparer ambiance, voix et effets

> « Je veux entendre les indications et les pas malgré le vent. »

## Intervention

1. Établis une scène répétable avec vent, pas, signal court et dialogue. Coupe chaque source séparément pour distinguer clip agressif, double lecture et accumulation de plusieurs sources.
2. Dessine le routage. Pour les Sound existants, sépare les SoundGroup. Pour le graphe moderne, suis les Wire de chaque AudioPlayer vers l’émetteur spatial ou la sortie et contrôle le gain avec un AudioFader dédié.
3. Commence par réduire le vent. Si le dialogue reste masqué, baisse temporairement l’ambiance pendant les répliques ; conserve le volume choisi par le joueur et restaure-le après la dernière voix.
4. Vérifie les distances d’atténuation des sources 3D. Sur les événements simultanés, plafonne les lecteurs concurrents plutôt que d’augmenter le volume général.

**Piège :** Multiplier le gain courant à chaque changement finit par écraser le réglage de départ.

## Preuve attendue

Livre les chemins de routage et valeurs avant/après. Sur casque puis haut-parleur, teste dialogue coupé, deux voix qui se chevauchent et cinq sources proches. Annonce explicitement si personne n’a écouté le résultat.

## Ressources

- [Roblox · objects](https://create.roblox.com/docs/audio/objects)
- [Roblox · effects](https://create.roblox.com/docs/audio/effects)
- [Roblox · groups](https://create.roblox.com/docs/sound/groups)
