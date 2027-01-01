---
name: rbx-camp
description: "Guider le placement d’une tente avec aperçu local, grille de terrain et arbitrage serveur des collisions."
---

# Monter une tente à plusieurs

> « Montre où poser la tente et explique les emplacements refusés. »

## Intervention

1. Dans StarterPlayerScripts, projette le curseur vers le sol avec Workspace:Raycast ; exclus avatar et aperçu. Affiche une silhouette sans collision ni requête et un libellé précis : trop loin, pente, occupé ou poser. Prévois Confirmer et Annuler.
2. Dans ce prototype plat, arrondis X et Z à des cellules de 8 studs. Envoie seulement les deux indices entiers. Le serveur limite le débit, vérifie personnage vivant, parcelle et inventaire puis appelle Cell(i, j, root.Position.X, root.Position.Z).
3. À partir des coordonnées renvoyées, sonde le sol au centre et aux quatre coins. Refuse trou, étage interdit, dénivelé excessif ou distance 3D hors limite. Déduis pivot et volume du modèle serveur, jamais de l’aperçu.
4. Vérifie le volume avec GetPartBoundsInBox et OverlapParams, hors support autorisé. Réserve toutes les cases couvertes sans suspension entre contrôle et écriture. Décompte un kit, pose le modèle serveur ; restitue kit et réservations si échec.
5. Envoie la décision au client, supprime l’aperçu à l’acceptation ou à l’annulation, sans masquer le motif de refus. Libère les cases au démontage serveur.

**Piège :** Cell ne valide que le plan XZ ; ne jamais confondre son résultat avec une autorisation finale.

## Preuve attendue

Deux joueurs valident la même case : exactement une tente et un seul kit consommé. Répète au bord du pont, au-dessus d’une autre plateforme et avec deux cases voisines dont les toiles se chevauchent.

## Ressources

- [Roblox · raycasting](https://create.roblox.com/docs/workspace/raycasting)
- [Roblox · WorldRoot](https://create.roblox.com/docs/reference/engine/classes/WorldRoot)
- [Roblox · client-server-boundary](https://create.roblox.com/docs/scripting/security/client-server-boundary)
- [Module Luau à adapter](scripts/Cell.luau)
