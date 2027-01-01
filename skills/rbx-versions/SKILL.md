---
name: rbx-versions
description: "Préparer un point de retour, diagnostiquer une différence Studio/publication et sécuriser une migration de place."
---

# Revenir à une version saine

> « Mon correctif marche en Play mais pas dans le jeu lancé depuis Roblox. »

## Intervention

1. Identifie expérience, place de départ, version testée et version publiée. Compare au serveur en cours avec game.PlaceId et game.PlaceVersion. Ne suppose pas qu’un enregistrement local est publié.
2. Consigne les dépendances hors version de place : données, configuration distante, accès aux assets, autres places. Note une version de retour avec ses contraintes de schéma.
3. Sur une copie, rejoue l’entrée, les transitions et la reprise d’une ancienne sauvegarde. Vérifie la coexistence d’anciens et nouveaux serveurs avant une modification de contrat.
4. Prépare des notes de version et un critère d’arrêt mesurable. Ne publie pas, ne restaure pas et ne redémarre pas les serveurs sans autorisation explicite. Après autorisation, contrôle la version dans un nouveau serveur.

**Piège :** Réouvrir une ancienne version de place ne restaure pas les profils DataStore.

## Preuve attendue

Livre un tableau local / enregistré / publié / observé, les cases inconnues et la marche arrière pour le code et les données séparément.

## Ressources

- [Roblox · version-history](https://create.roblox.com/docs/projects/version-history)
- [Roblox · update-games](https://create.roblox.com/docs/projects/update-games)
- [Roblox · publish-games-and-places](https://create.roblox.com/docs/production/publishing/publish-games-and-places)
