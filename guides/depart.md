# Premier test · Une victoire ou une égalité ?

Tu peux suivre ce guide avec Studio seul. Pas de terminal, de plugin, d’IA ni de publication. Les fichiers Luau sont du texte à lire et à copier dans le bon objet.

## Un calcul visible en cinq étapes

1. Dans une place de test vide, affiche **Explorer** et **Output**.
2. Sous **ServerScriptService**, ajoute un **ModuleScript**. Renomme-le `Result` et remplace son contenu par [Result.luau](../skills/rbx-manches/scripts/Result.luau).
3. Dans le même service, ajoute un **Script** nommé `Essai`. Remplace son contenu par :

```luau
local result = require(script.Parent:WaitForChild("Result"))
local function afficher(scores)
    local mode, premiers = result(scores)
    print(mode, table.concat(premiers, ", "))
end

afficher({Corail = 7, Jade = 7})
afficher({Corail = 7, Jade = 8})
afficher({})
```

4. Lance Play, consulte Output côté serveur. Les trois résultats utiles sont `tie Corail, Jade`, `winner Jade` et `empty` (les espaces et préfixes de Studio peuvent varier).
5. Arrête Play. Ajoute une troisième équipe à 7 dans le premier appel. Avant de relancer, prédis l’ordre. Le module trie les identifiants à égalité pour stabiliser le podium.

**Pourquoi deux fichiers ?** Le ModuleScript retourne une fonction. Le Script choisit quand l’appeler. Ainsi, on peut tester la règle de classement sans caméra, sans réseau et sans lancer une vraie partie.

## Où mettre le reste ?

| Objet | Rôle | Exemple de piège |
| :-- | :-- | :-- |
| ServerScriptService | Décisions serveur et modules privés | Ne laisse pas l’interface écrire le score. |
| ReplicatedStorage | Contrats réseau et modules visibles des deux côtés | Aucun secret ici ; client et serveur n’ont pas la même mémoire. |
| StarterPlayerScripts | Contrôleurs locaux persistants pour un joueur | Ne réinstalle pas un raccourci à chaque réapparition. |
| StarterCharacterScripts | Comportement d’une vie de personnage | Débranche les événements de la vie précédente. |
| StarterGui → PlayerGui | Modèle d’interface puis copie active du joueur | Modifier uniquement le modèle ne cible pas forcément la copie déjà affichée. |
| Workspace | Monde visible, parfois chargé par zones | Un client éloigné peut ne pas avoir reçu toutes les pièces. |

## Débogage minimal

- Rien dans Output : assure-toi que le second objet est un **Script**, activé, et que le filtre affiche le serveur.
- Attente sur Result : les deux objets doivent être frères sous le même service, le premier doit s’appeler exactement `Result`.
- Une erreur sur require : relis la première erreur du ModuleScript, pas seulement la dernière ligne du Script appelant.
- L’exemple réussit : passe à [l’atelier du camp](../examples/camp/README.md) pour séparer aperçu local et décision serveur.

Références : [emplacements des scripts](https://create.roblox.com/docs/scripting/locations), [ModuleScripts](https://create.roblox.com/docs/scripting/module), [modes de test](https://create.roblox.com/docs/studio/testing-modes).
