---
name: rbx-boutique
description: "Traiter un produit développeur via ProcessReceipt sans crédit doublé, y compris si le serveur s’arrête."
---

# Accorder un achat une seule fois

> « Une nouvelle tentative sur le même reçu ne doit pas rendre les pièces deux fois. »

## Intervention

1. Sépare produits consommables et passes permanents. Déclare un gestionnaire ProcessReceipt unique côté serveur et une table ProductId → quantité autorisée. Écarte tout montant fourni par le client.
2. Dans un stockage de test, transforme profil et identifiant PurchaseId dans une seule écriture atomique. Grant(profile, receiptId, units) illustre la transformation sans effet externe ; évite toute sauvegarde concurrente depuis un cache périmé.
3. Renvoie PurchaseGranted seulement après confirmation durable, y compris si le reçu était déjà traité. En cas d’échec ou de produit inconnu, retourne NotProcessedYet et signale le défaut sans enregistrer le contenu sensible du reçu.
4. Synchronise le solde affiché après confirmation. Prévois une stratégie de capacité et de déduplication durable avant exploitation : le dictionnaire seen de la démonstration grandit sans limite.

**Piège :** PromptProductPurchaseFinished signale la fin d’une fenêtre, pas une preuve d’attribution.

## Preuve attendue

Sans achat réel, injecte un reçu fictif sur deux traitements concurrents et une coupure après écriture mais avant réponse. Le solde final doit augmenter une fois. Deux reçus distincts du même produit doivent compter deux fois.

## Ressources

- [Roblox · developer-products](https://create.roblox.com/docs/production/monetization/developer-products)
- [Roblox · MarketplaceService](https://create.roblox.com/docs/reference/engine/classes/MarketplaceService)
- [Roblox · data-stores](https://create.roblox.com/docs/cloud-services/data-stores)
- [Module Luau à adapter](scripts/Grant.luau)
