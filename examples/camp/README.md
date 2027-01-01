# Atelier · Deux joueurs veulent la même case

**Mission.** Montrer une empreinte sur le sol, puis monter une petite tente que les deux joueurs voient. Le serveur décide qui obtient la case. Le perdant garde son kit. Aucune image à importer, aucun compte ni service externe à configurer dans les scripts.

### Démarrage rapide

Ouvre le fichier [Bivouac.rbxlx](Bivouac.rbxlx) téléchargé dans Roblox Studio comme **lieu local séparé**. Le sol, le point de départ et les quatre scripts y sont déjà. Passe à la section 2. Une fois la partie lancée, éloigne légèrement la caméra et incline-la vers une case voisine du point de départ. Le point de départ lui-même est occupé.

Pour reconstruire ce fichier après une modification des modules, depuis la racine du dépôt avec [Rojo](https://rojo.space/docs/v7/project-format/) 7.8.1 : `rojo build examples/camp/camp.project.json -o examples/camp/Bivouac.rbxlx`. Aucun besoin de brancher Rojo à un jeu.

### Autre option : montage manuel

Sur une **nouvelle Baseplate de laboratoire**, sans autre script métier, conserve le sol horizontal ancré nommé `Baseplate` et le point de départ. Ne travaille pas sur une place publique. Le modèle est volontairement fait de deux panneaux géométriques simples.

## 1. Installer quatre fichiers

Arrête la simulation. Dans l’Explorateur de Studio, survole le parent, clique sur **+**, choisis le type ci-dessous, renomme l’objet **sans extension** puis remplace tout son texte par le fichier lié. Pour la version manuelle, les noms `Cell` et `Budget` doivent correspondre exactement.

| Parent | Type et nom | Contenu à copier |
| :-- | :-- | :-- |
| ReplicatedStorage | ModuleScript · Cell | [Cell.luau](../../skills/rbx-camp/scripts/Cell.luau) |
| ServerScriptService | ModuleScript · Budget | [Budget.luau](../../skills/rbx-remotes/scripts/Budget.luau) |
| ServerScriptService | Script · Camp | [Camp.server.luau](Camp.server.luau) |
| StarterPlayer → StarterPlayerScripts | LocalScript · Camp | [Camp.client.luau](Camp.client.luau) |

Le serveur crée `ReplicatedStorage.CampRequest`. Ne crée pas une deuxième copie. Dans chaque session, chaque joueur dispose d’une tente ; quitter remet sa case en jeu. Ni monnaie, ni données persistantes. Arrête et relance pour recommencer après une pose ou une annulation.

## 2. Essayer à une personne

1. Lance **Play**, pas une simulation sans joueur. Éloigne-toi de la plaque de départ. Oriente la caméra vers le sol, quelques pas devant toi ; le centre de la vue détermine la case.
2. Avance jusqu’à ce que l’empreinte passe au vert avec une clé telle que `1:1`. Le vert signifie « à portée », pas « déjà autorisé ». Si le pointeur vise le ciel ou un autre objet, l’empreinte disparaît.
3. Choisis **Poser**. Le serveur recontrôle la distance en 3D, le support, le volume et le kit. Une tente apparaît, ou le motif de refus s’affiche brièvement. Si le personnage est lui-même dans le volume, recule un peu.
4. Redémarre. Choisis **Annuler**. Le serveur ne doit créer aucune tente.

## 3. Prouver l’arbitrage à deux

Dans le mode **Server & Clients** de Studio, lance deux clients. Place-les hors de la future tente, sur deux côtés d’une même case. Compare les coordonnées affichées avant d’appuyer.

| Action | Résultat requis |
| :-- | :-- |
| A et B confirment la même clé | Un seul modèle Bivouac dans le Workspace du serveur. L’autre joueur reçoit un refus ou doit réorienter sa vue si la tente occulte déjà le sol. |
| Le joueur refusé vise une autre case | Deux tentes visibles depuis les deux clients. |
| A quitte la session | Il ne reste que la tente de B. |
| Une pièce solide occupe une partie de la surface | Le serveur refuse la pose ; aucun kit consommé. |

## 4. Lire le contrat

```text
caméra locale → indices i,j → CampRequest → budget individuel
                                            │
        silhouette seule                    ├─ vie, kit, grille, distance
        (jamais répliquée)                   ├─ 5 sondes sol + boîte libre
                                            └─ réservation + modèle serveur
        message local ← succès / motif ←────────────┘
```

Le client peut prédire la géométrie car il connaît la grille, mais pas écrire la réservation. Le point d’arbitrage est un bloc sans pause dans **un seul** Script serveur, pas une transaction interserveurs. Le débit est limité ; les demandes excédentaires sont ignorées et l’interface se déverrouille après trois secondes. Sous une latence supérieure, une réponse peut arriver après cette attente : pour une version avec actions multiples, associe requête et réponse avec un identifiant.

## Si rien ne s’affiche

- **Output signale Cell ou Budget** : contrôle le parent, le type ModuleScript et les majuscules.
- **CampRequest absent** : inspecte d’abord Output côté serveur. Vérifie le nom, l’ancrage et l’orientation du sol.
- **Aucune empreinte** : vérifie que le rayon central rencontre directement Baseplate, pas le SpawnLocation. Vérifie aussi le type LocalScript et l’emplacement sous StarterPlayer.
- **Aperçu vert, pose refusée** : normal si le volume est occupé. Déplace la caméra pour éviter ton avatar, la plaque de départ ou un obstacle.

### Limites avant un vrai jeu

Cet exercice ne traite pas Terrain, les murs entre joueur et case, les parcelles privées, les inventaires persistants, ni les commandes de construction en continu. Pour évoluer, commence par [la fiche camp](../../skills/rbx-camp/SKILL.md), puis [les vérifications multijoueurs](../../skills/rbx-multi/SKILL.md). Vérifie dans Studio avant intégration : la compilation locale n’exécute pas la physique ni la réplication.
