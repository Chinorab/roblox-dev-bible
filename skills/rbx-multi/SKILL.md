---
name: rbx-multi
description: "Diagnostiquer un écart entre mode solo, serveur Studio, deux clients et session privée publiée."
---

# Reproduire un défaut à deux clients

> « Chez moi tout marche, mais mon ami ne voit pas la porte. »

## Intervention

1. Nomme trois observateurs : serveur S, acteur A et témoin B. Consigne version, réglages de streaming et état initial. Reproduis sans changer de code avec Server & Clients et deux clients.
2. Sur S, journalise la transition avec un identifiant de manche et un numéro croissant. Sur A et B, note séparément réception et rendu ; n’ordonne pas les événements par comparaison d’horloges locales.
3. Fais arriver un joueur après l’ouverture. Fournis un état initial versionné puis des changements ordonnés ; ignore les révisions antérieures au dernier instantané appliqué.
4. Rejoue avec délai réseau, puis avec départ de A pendant la transition. Si Studio seul réussit, vérifie version de place, permissions d’assets et branches IsStudio sans publier.

**Piège :** FireAllClients ne rejoue pas le passé à un nouveau joueur.

## Preuve attendue

Livre une matrice S/A/B/arrivée tardive pour fermé, ouvert, nouvelle manche. Si S et A convergent mais pas B, distingue événement non reçu et modèle non chargé avant de corriger.

## Ressources

- [Roblox · testing-modes](https://create.roblox.com/docs/studio/testing-modes)
- [Roblox · network-simulator](https://create.roblox.com/docs/studio/network-simulator)
