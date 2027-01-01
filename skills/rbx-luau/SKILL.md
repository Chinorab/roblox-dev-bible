---
name: rbx-luau
description: "Extraire et typer en Luau strict une règle de score, de seuil ou de durée testable sans Studio."
---

# Isoler la règle de jeu

> « Pourquoi le compteur de victoire se déclenche-t-il deux fois ? »

## Intervention

1. Repère tous les auteurs du compteur. Confie le score au serveur ; transforme le HUD en lecteur de la valeur confirmée.
2. Écris un ModuleScript sans accès à game ni horloge. Passe les nombres en paramètres : `local function franchit(avant: number, apres: number, but: number): boolean` puis `return avant < but and apres >= but`, `end`, `return franchit`. Active `--!strict` en tête.
3. Décide si une baisse de score peut rouvrir le seuil. Si non, garde un drapeau par manche dans le contrôleur serveur ; ferme-le avant toute opération qui peut suspendre le script.
4. Raccorde le module à une seule transition puis supprime les anciennes émissions concurrentes après comparaison. Ne confonds pas le cache du module et un état partagé entre client et serveur.

**Piège :** Un test d’égalité stricte rate le saut direct de 9 à 12.

## Preuve attendue

Pour un but de 10, teste 9→9, 9→10, 9→12 et 10→11 : faux, vrai, vrai, faux. Simule deux notifications à la même frame ; une seule victoire doit être attribuée. Livre la table entrée/sortie.

## Ressources

- [Roblox · type-checking](https://create.roblox.com/docs/luau/type-checking)
- [Roblox · module](https://create.roblox.com/docs/scripting/module)
