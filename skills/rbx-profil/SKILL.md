---
name: rbx-profil
description: "Identifier une dépense CPU, graphique ou réseau dans MicroProfiler et valider une optimisation reproductible."
---

# Trouver les images lentes

> « Le jeu est fluide sauf à l’arrivée du train. »

## Intervention

1. Définis appareil, qualité, trajet, caméra, nombre de joueurs et instant du symptôme. Isole le premier chargement des passages suivants. Mesure des durées d’image en millisecondes ; 60 images/s correspondent à environ 16,7 ms.
2. Prends une capture MicroProfiler avant et pendant le pic. Sépare client et serveur. Ajoute debug.profilebegin et debug.profileend autour d’un bloc court sans attente, sans laisser de sortie anticipée non refermée.
3. Choisis le test qui tranche : désactiver localement une couche de rendu, suspendre une tâche en copie de test ou compter les messages. Compare le coût mesuré, pas seulement la présence d’une barre colorée.
4. Corrige le bloc responsable puis rejoue le même trajet plusieurs fois. Compare médiane et 95e centile sur des séries de durée comparable ; vérifie mémoire et qualité visuelle.

**Piège :** Une moyenne de FPS peut cacher une pause très visible toutes les cinq secondes.

## Preuve attendue

Fournis une ligne par mesure : plateforme, scénario, nombre d’images, médiane, p95, pic et cause probable. Si aucune capture n’est disponible, donne un protocole, jamais un gain inventé.

## Ressources

- [Roblox · microprofiler](https://create.roblox.com/docs/performance-optimization/microprofiler)
- [Roblox · identify](https://create.roblox.com/docs/performance-optimization/identify)
- [Roblox · scriptprofiler](https://create.roblox.com/docs/studio/optimization/scriptprofiler)
