---
name: rbx-dialogue
description: "Concevoir un dialogue PNJ localisable, interrompable et sans double attribution de récompense."
---

# Des dialogues qui résistent aux interruptions

> « Je veux passer le texte sans choisir la réponse par erreur. »

## Intervention

1. Représente chaque nœud par identifiant, clé de localisation et transitions autorisées. Vérifie destinations manquantes, sorties accessibles et cycles intentionnels avant le rendu.
2. Déclenche une session depuis le PNJ. Vérifie côté serveur accès, distance et progression au départ et à chaque choix utile. Le client ne transmet que l’identifiant du choix.
3. Assigne la phrase entière au TextLabel. Révèle-la via MaxVisibleGraphemes plutôt qu’en découpant les octets. Une première activation termine la phrase ; seule la suivante sélectionne une réponse.
4. À l’éloignement, au décès ou à la fermeture, invalide la session et annule les tâches d’écriture. Rends la caméra et les entrées. Toute récompense dépend d’une transition serveur unique.

**Piège :** Ne te fie pas à la longueur en octets d’une chaîne UTF-8 pour révéler les caractères.

## Preuve attendue

Teste « Étoile ⭐ », une phrase avec balise, un double appui et une disparition du PNJ pendant le texte. Aucun choix tardif ni gain en double.

## Ressources

- [Roblox · proximity-prompts](https://create.roblox.com/docs/ui/proximity-prompts)
- [Roblox · rich-text](https://create.roblox.com/docs/ui/rich-text)
- [Roblox · TextLabel](https://create.roblox.com/docs/reference/engine/classes/TextLabel)
- [Vidéo Roblox · 4:02](https://www.youtube.com/watch?v=oemMqSgj7pw&t=242s)
