---
name: rbx-remotes
description: "Concevoir un RemoteEvent client vers serveur avec validation, limitation de débit et refus explicites."
---

# Valider une intention réseau

> « Le joueur doit ouvrir un coffre, pas choisir la récompense. »

## Intervention

1. Définis le contrat : le client transmet seulement un identifiant court de coffre. Le premier paramètre de OnServerEvent est le Player fourni par le moteur ; n’accepte pas un autre propriétaire dans la charge utile.
2. Crée un Budget par joueur et par action, par exemple `Budget(4, 2, os.clock())` ; refuse si `take(os.clock())` est faux. Libère les compteurs lors de PlayerRemoving.
3. Valide forme, longueur et identifiant dans un registre serveur. Vérifie état vivant, proximité, droit et disponibilité. Déduis la récompense de la configuration serveur.
4. Réserve le coffre avant tout appel suspendu. Donne une seule fois, traite l’échec puis renvoie l’état confirmé au demandeur. Limite aussi les messages de refus.

**Piège :** Le budget freine une rafale mais ne prouve ni la propriété ni l’unicité d’un achat.

## Preuve attendue

Dans une place de test, deux clients ouvrent le même coffre ; un seul reçoit le gain. Simule aussi une clé inconnue, une distance excessive et six demandes simultanées : vérifie que les refus ne modifient aucun solde.

## Ressources

- [Roblox · remote](https://create.roblox.com/docs/scripting/events/remote)
- [Roblox · client-server-boundary](https://create.roblox.com/docs/scripting/security/client-server-boundary)
- [Module Luau à adapter](scripts/Budget.luau)
