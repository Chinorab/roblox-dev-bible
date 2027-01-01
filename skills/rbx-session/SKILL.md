---
name: rbx-session
description: "Corriger les doubles événements, fuites et scripts qui cessent de fonctionner après réapparition."
---

# Un seul abonnement par vie

> « Après trois morts, un clic joue quatre fois le même son. »

## Intervention

1. Identifie les durées : session du joueur, présence d’un personnage, ouverture d’un panneau. Range les raccourcis persistants dans StarterPlayerScripts et la logique par avatar dans StarterCharacterScripts, sans cloner les deux.
2. Pour un contrôleur persistant, écoute CharacterAdded et traite aussi le Character courant. Rends l’attachement idempotent en comparant l’instance active.
3. Regroupe par personnage les connexions, pistes et tâches. À CharacterRemoving du personnage correspondant, déconnecte, arrête puis libère tes références. Ignore un retrait tardif portant sur un autre avatar.
4. Après chaque attente, revérifie l’identité active avant de poursuivre ; un compteur de génération évite de relancer un effet sur un avatar détruit.

**Piège :** Un LocalScript dans une interface recréée au respawn ne doit pas réinstaller les abonnements globaux.

## Preuve attendue

Trace l’identifiant de vie et le nombre d’abonnements actifs. Rejoins tardivement puis réapparais cinq fois : un clic doit produire un seul événement, zéro sur les anciennes vies.

## Ressources

- [Roblox · locations](https://create.roblox.com/docs/scripting/locations)
- [Roblox · Player](https://create.roblox.com/docs/reference/engine/classes/Player)
