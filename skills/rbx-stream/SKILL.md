---
name: rbx-stream
description: "Adapter une interface ou une interaction à StreamingEnabled et aux objets absents puis rechargés sur le client."
---

# Traverser un monde chargé par zones

> « Une fois revenu au village je ne peux plus ouvrir certaines portes. »

## Intervention

1. Vérifie StreamingEnabled dans Studio. Étiquette les portes côté serveur et donne à chaque interaction un identifiant stable. Le serveur reste propriétaire de l’état ouvert ou fermé.
2. Sur le client, connecte les signaux d’ajout et de retrait de CollectionService puis traite GetTagged. Rends l’attachement idempotent ; attends les dépendances avec délai et revérifie leur présence.
3. À la sortie de zone, retire l’interface et les connexions de l’instance sans effacer l’état métier. Au retour, reconstruis la vue depuis le dernier état confirmé.
4. Si l’interaction exige toutes les pièces du modèle en même temps, étudie le mode Atomic sur ce seul groupe. Ne garde pas le village entier en mémoire pour masquer un défaut de synchronisation.

**Piège :** La disparition locale d’un objet ne signifie pas que le serveur l’a détruit.

## Preuve attendue

Éloigne A jusqu’au déchargement confirmé ; B ouvre la porte. Au retour de A, la bonne pose doit apparaître avec une seule interaction disponible. Répète trois fois.

## Ressources

- [Roblox · streaming](https://create.roblox.com/docs/workspace/streaming)
- [Roblox · techniques](https://create.roblox.com/docs/workspace/streaming/techniques)
- [Roblox · CollectionService](https://create.roblox.com/docs/reference/engine/classes/CollectionService)
