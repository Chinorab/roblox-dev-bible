---
name: rbx-ik
description: "Adapter une pose R15 avec IKControl sans déplacer le point de prise ni bloquer les autres animations."
---

# Poser une main R15 sur une poignée

> « La main gauche flotte devant la poignée quand le personnage marche. »

## Intervention

1. Sur un mannequin R15 et un avatar de proportions différentes, vérifie la chaîne LeftUpperArm → LeftLowerArm → LeftHand. Prépare une prise extérieure à cette chaîne ; place un Attachment au point de contact voulu.
2. Crée le contrôle avec `Reach(humanoid, target)`. Le module utilise Position et vise le centre de la main : décale la cible pour la paume. Si la rotation est essentielle, prépare les axes de prise et passe à Transform avec un décalage d’effecteur.
3. Si le coude se retourne, place un Pole latéral cohérent ; teste une cible à portée avant de réduire SmoothTime. Diminue progressivement le poids quand la prise devient impossible.
4. À la libération, coupe Enabled puis détruis le contrôle. Si tous les joueurs doivent voir la pose, vérifie que la cible et le contrôle existent pour chaque observateur.

**Piège :** Weight à zéro n’éteint pas forcément tous les effets du lissage ; pour restituer la pose, désactive le contrôle.

## Preuve attendue

Documente un cycle prendre → marcher → relâcher → reprendre sur deux gabarits. Compte exactement un LeftGrip actif à la prise et zéro au repos. Vérifie un témoin distant.

## Ressources

- [Roblox · inverse-kinematics](https://create.roblox.com/docs/animation/inverse-kinematics)
- [Roblox · IKControl](https://create.roblox.com/docs/reference/engine/classes/IKControl)
- [Roblox · rig-builder](https://create.roblox.com/docs/studio/rig-builder)
- [Module Luau à adapter](scripts/Reach.luau)
