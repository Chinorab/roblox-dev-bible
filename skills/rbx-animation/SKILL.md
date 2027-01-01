---
name: rbx-animation
description: "Corriger une piste jouée sur un seul client, une pose écrasée ou des animations de PNJ absentes."
---

# Répliquer une animation de personnage

> « Mon personnage salue, mais les autres ne le voient pas. »

## Intervention

1. Vérifie rig, propriétaire et droits de lecture de l’animation. Identifie l’Animator sous le Humanoid ou AnimationController : il doit avoir été créé côté serveur et répliqué pour une lecture partagée.
2. Sur le personnage du joueur, utilise l’Animator existant depuis son client. Pour un PNJ partagé, charge et joue la piste sur le serveur. Attends que le rig soit dans Workspace avant le chargement.
3. Charge la piste une fois par Animator. Choisis la priorité sur les articulations utiles ; si le geste bloque la marche, enlève les clés de jambes inutiles avant d’augmenter la priorité.
4. Prévois interruption, arrêt et remplacement de l’avatar. Déconnecte les marqueurs et oublie le cache de l’ancien Animator. Les effets de jeu restent validés par le serveur.

**Piège :** Un Animator créé uniquement dans un LocalScript peut donner l’illusion d’un succès en mode solo.

## Preuve attendue

Compare A, B et un PNJ pendant marche, geste interrompu et nouvelle vie. Observe les pistes jouées et contrôle qu’une action produit un geste, pas une pile de pistes.

## Ressources

- [Roblox · using](https://create.roblox.com/docs/animation/using)
- [Roblox · events](https://create.roblox.com/docs/animation/events)
- [Roblox · Animator](https://create.roblox.com/docs/reference/engine/classes/Animator)
