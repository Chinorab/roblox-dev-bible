---
name: rbx-file
description: "Choisir une MemoryStoreQueue pour une file temporaire tolérant les doublons, les départs et les reprises."
---

# Distribuer une tâche entre serveurs

> « Quand un serveur disparaît, la demande de groupe ne doit pas rester bloquée. »

## Intervention

1. Vérifie que la tâche supporte l’expiration. Exclus les soldes et les reçus durables. Nomme une file par environnement et par version du protocole pour séparer les essais.
2. Associe à chaque requête un identifiant unique, une date limite et une charge minimale. Choisis une expiration métier et un délai d’invisibilité distinct, supérieur au traitement courant.
3. Lis un élément à la fois pour le premier prototype. Vérifie que le groupe existe encore ; réserve la tâche par son identifiant avant tout effet. Retire avec RemoveAsync et l’identifiant de lecture seulement après succès ou rejet définitif.
4. Si le serveur meurt avant le retrait, accepte la prochaine livraison sans répéter l’effet. Sur erreur temporaire, espace les reprises et mesure l’ancienneté de la file sans requêtes en boucle.

**Piège :** L’identifiant du lot lu sert au retrait. Il ne remplace pas l’identifiant métier de chaque tâche.

## Preuve attendue

Simule arrêt après lecture, arrêt après effet et demande expirée. Attends respectivement reprise, déduplication et zéro affectation. Indique les durées choisies et le traitement des abandons.

## Ressources

- [Roblox · queue](https://create.roblox.com/docs/cloud-services/memory-stores/queue)
- [Roblox · best-practices](https://create.roblox.com/docs/cloud-services/memory-stores/best-practices)
- [Roblox · data-stores-vs-memory-stores](https://create.roblox.com/docs/cloud-services/data-stores-vs-memory-stores)
