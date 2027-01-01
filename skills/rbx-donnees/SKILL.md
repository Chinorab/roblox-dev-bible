---
name: rbx-donnees
description: "Concevoir un profil versionné, récupérer après une panne DataStore et éviter la perte de données concurrentes."
---

# Migrer des sauvegardes sans les écraser

> « Mes anciennes parties stockent gold et les nouvelles utilisent coins. »

## Intervention

1. Travaille dans une expérience de test isolée avec des profils factices ; n’active pas l’accès Studio aux données de production. Attribue une clé stable par UserId et un schéma versionné par valeur.
2. Sépare absence confirmée et erreur de lecture. En cas d’erreur, bloque les écritures et propose une reprise bornée. Pour une valeur lue, valide puis transforme avec Upgrade ; une version inconnue arrête la migration.
3. Dans UpdateAsync, applique une transformation pure à la dernière valeur, sans attente ni attribution externe. Préserve les métadonnées et les UserIds associés si le projet les utilise. Une opération rejouable doit conserver son identifiant ou sa révision.
4. Si deux sessions écrivent, définis la politique de conflit avant d’enregistrer : auteur exclusif avec expiration ou fusion d’opérations. Échelonne les sauvegardes, traite les erreurs sous pcall et borne les tentatives de fermeture.

**Piège :** UpdateAsync ne réconcilie pas tout seul deux copies locales si le callback remplace la valeur au lieu d’en tenir compte.

## Preuve attendue

Teste profil absent, v1, v2, version future et panne de lecture. Applique deux fois la migration : même solde, autres champs conservés, aucune écriture de profil vide après une erreur. Montre comment restaurer un échantillon de test.

## Ressources

- [Roblox · data-stores](https://create.roblox.com/docs/cloud-services/data-stores)
- [Roblox · best-practices](https://create.roblox.com/docs/cloud-services/data-stores/best-practices)
- [Roblox · versioning-listing-and-caching](https://create.roblox.com/docs/cloud-services/data-stores/versioning-listing-and-caching)
- [Module Luau à adapter](scripts/Upgrade.luau)
