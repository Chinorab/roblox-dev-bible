# L’atelier Roblox Learn

**Pars d’un problème, pas d’une liste de vidéos.** Après avoir décompressé le dépôt, ouvre `sources/Explorer.html` dans ton navigateur. Aucune installation ni connexion pour lire les fiches et le code. L’ouverture des références officielles demande Internet. Sur GitHub, utilise les liens ci-dessous : le site affiche le code source du fichier HTML.

| Point d’entrée | Ce qu’on y trouve |
|---|---|
| [Ateliers vidéo](ateliers.md) | Pour chaque passage étudié : lien horodaté, technique, exercice, fiche et API associée. |
| [Catalogue vidéo](videos.md) | Titres et liens YouTube. Une vidéo sans repère est une piste de lecture, pas une leçon déjà traitée. |
| [Guides et API](docs.json) | Index local pour retrouver un membre comme `GetMarkerReachedSignal`, un type ou une rubrique. |
| [Défi en conditions réelles](terrain.md) | Neuf points à tester dans un prototype de campement, du pont jusqu’au mixage du vent. |

### Comment lire les résultats

**Skill** : une consigne exploitable par un agent, avec un test. **Atelier** : une idée issue d’un passage sous-titré, suivie d’une expérience proposée. **Vidéos** : ensemble du catalogue, y compris les ateliers. **Guides**, **API** et **Cloud** : entrées techniques en anglais ; rechercher le nom de l’API sans le traduire. Les champs sont interrogeables hors ligne, pas le texte intégral des sources.

### Provenance et limites

État du 1er janvier 2027, à partir de [Roblox Learn](https://create.roblox.com/docs), de [More](https://create.roblox.com/docs/learn/more) et de la [révision du 31 décembre de Roblox/creator-docs](https://github.com/Roblox/creator-docs/tree/589c6d4227f1c89145ba8735f279362ae51233cc/content/en-us).

- **1 051 fichiers Markdown** parcourus par programme pour relever les titres, chemins et références à des types du moteur. Ce total inclut les fragments, pas uniquement des pages autonomes.
- **1 233 fichiers YAML** du moteur analysés pour relever les classes, types, énumérations, bibliothèques et variables globales. La recherche d’un membre ne valide ni ses permissions ni son contexte d’exécution. Consulter la fiche officielle avant emploi.
- **111 entrées Open Cloud** relevées dans l’[index Cloud](https://create.roblox.com/docs/cloud/llms.txt). Il s’agit d’un répertoire de liens, pas de tests effectués sur des comptes. Ne jamais intégrer de clé au client.
- **339 vidéos uniques** : union des identifiants relevés sur les pages Learn et More (140) et dans le [catalogue](https://github.com/Roblox/creator-docs/blob/589c6d4227f1c89145ba8735f279362ae51233cc/content/en-us/learn/videos.json) (338). Un même film n’est compté qu’une fois. Ne sont pas inclus tous les médias courts intégrés à chaque page de documentation ni tout YouTube.
- **Première édition : 40 ateliers** à partir de passages de sous-titres, dont certains automatiques. Ni visionnage intégral des vidéos ni lecture manuelle exhaustive du corpus. Les gestes visibles seulement à l’écran, les noms techniques mal transcrits et les fonctions en bêta doivent être vérifiés. Les autres entrées vidéo restent à étudier. Les fiches, défis et exemples sont des créations indépendantes ; aucun média ni transcription intégrale n’est redistribué.

### Entretenir la bibliothèque

1. Vérifier la date et le lien de la source. Pour une évolution d’API, comparer la [référence moteur](https://create.roblox.com/docs/reference/engine/llms.txt) et la [documentation générale](https://create.roblox.com/docs/llms.txt). Dans `docs.json`, chaque ligne contient catégorie, titre, URL, mots-clés ou membres, chemin, puis les 16 premiers caractères du SHA-256 du texte UTF-8 normalisé en LF (vide pour Cloud).
2. Pour ajouter un atelier, identifier la vidéo par son `id` dans `videos.json`. Ajouter à `notes.json` un objet avec `id`, `t` (secondes), `api`, `title`, `idea`, `test` et `skill` (dossier sans le préfixe `rbx-`). Ne jamais convertir un titre seul en leçon.
3. Depuis la racine, exécuter `python sources/build.py` puis `python tools/bible.py check`. Le premier régénère l’explorateur et les deux listes Markdown sans requête réseau. Il ne rafraîchit pas les sources distantes. Le second contrôle la structure et les références des skills. Vérifier séparément le comportement dans Studio.
