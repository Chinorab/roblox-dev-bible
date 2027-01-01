---
name: rbx-vfx
description: "Créer des effets courts avec ParticleEmitter, qualité par distance et budget partagé côté client."
---

# Limiter les particules sans perdre le signal

> « Les étincelles font chuter le débit d’images quand plusieurs joueurs se rejoignent. »

## Intervention

1. Sépare le fait de jeu confirmé du rendu local. Transmets position et type d’effet plutôt que des instances physiques. Déduplique les événements déjà prédits par le client.
2. Oriente un Attachment selon la surface. Pour un éclat ponctuel, mets Rate à zéro et appelle Emit avec le résultat de Burst(distance, remaining, reduced). remaining est un budget commun décrémenté après chaque émission.
3. Écarte les effets invisibles, réduis taille à l’écran et durée de vie des couches transparentes. Garde un signal alternatif visible si le budget atteint zéro.
4. Réutilise les émetteurs seulement après disparition des particules ; impose aussi une limite d’instances actives. Compare les captures MicroProfiler sur la même caméra.

**Piège :** Compter seulement les émetteurs ne mesure ni les particules vivantes ni le recouvrement à l’écran.

## Preuve attendue

Regroupe vingt événements sur une image. Avec un budget fixé à 30, aucune émission cumulée supérieure à 30 ; vérifie les seuils de 30 et 100 studs ainsi que le mode réduit. Compare le coût mesuré.

## Ressources

- [Roblox · particle-emitters](https://create.roblox.com/docs/effects/particle-emitters)
- [Roblox · microprofiler](https://create.roblox.com/docs/performance-optimization/microprofiler)
- [Module Luau à adapter](scripts/Burst.luau)
