---
name: rbx-voix
description: "Distinguer permission micro, disponibilité du chat vocal et routage spatial en jeu."
---

# Diagnostiquer le vocal sans bloquer la partie

> « L’icône du micro apparaît mais mon coéquipier ne m’entend pas. »

## Intervention

1. Sépare les couches : disponibilité du compte selon Roblox, autorisation du système, réglage de communication de l’expérience, configuration spécifique à la place puis routage des flux.
2. Sur le client local, appelle IsVoiceEnabledForUserIdAsync pour son propre UserId sous pcall. Distingue refus, résultat négatif et état inconnu en cas d’erreur. Ne collecte pas de justificatif personnel.
3. Si le statut est positif, teste le micro choisi, le mode muet et la distance avec un partenaire volontaire. Sur un graphe personnalisé, inspecte les routes d’entrée et d’écoute et leur nettoyage lors d’un changement d’équipe.
4. Garde une alternative non vocale pour progresser : signaux de groupe prédéfinis ou objectifs lisibles. Respecte les permissions de communication Roblox et ne force pas l’activation.

**Piège :** Un statut disponible ne prouve ni le bon périphérique ni l’audibilité à distance.

## Preuve attendue

Documente l’observation des deux côtés pour un compte éligible, un compte indisponible et une erreur réseau. Aucun enregistrement vocal nécessaire ; mentionne les cas non vérifiables en solo.

## Ressources

- [Roblox · voice-chat](https://create.roblox.com/docs/chat/voice-chat)
- [Roblox · VoiceChatService](https://create.roblox.com/docs/reference/engine/classes/VoiceChatService)
