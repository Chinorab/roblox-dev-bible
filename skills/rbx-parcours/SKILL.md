---
name: rbx-parcours
description: "Instrumenter un parcours débutant avec AnalyticsService et distinguer abandon, doublon et étape ignorée."
---

# Mesurer la première minute

> « Combien de nouveaux joueurs posent leur première tente ? »

## Intervention

1. Définis une population éligible et une séquence vérifiable : arrivée, kit obtenu, zone atteinte, première tente acceptée par le serveur. Note la définition exacte de chaque étape.
2. Choisis LogOnboardingFunnelStepEvent pour une initiation unique ; pour les parcours répétés, génère un identifiant par tentative et utilise les étapes récurrentes documentées. Ne change pas le sens d’un numéro en cours d’analyse.
3. Sur le serveur, déduplique les observations à la source. Ignore les transitions invalides ; utilise des catégories courtes plutôt que des noms ou messages libres. Ne ralentis pas le jeu si la télémétrie échoue.
4. Substitue un collecteur en mémoire dans Studio. Le service d’analyse d’entonnoir réel requiert un serveur d’expérience publiée ; distingue bien le test simulé de la collecte effective.

**Piège :** Les étapes sautées peuvent modifier l’interprétation du rapport ; vérifie les règles de comptage avant d’attribuer un abandon à l’interface.

## Preuve attendue

Rejoue arrivée → kit → kit → zone → refus → acceptation. Attends les étapes 1, 2, 3, 4 exactement une fois. Fournis les effectifs par étape et indique le dénominateur de chaque taux.

## Ressources

- [Roblox · funnel-events](https://create.roblox.com/docs/production/analytics/funnel-events)
- [Roblox · custom-fields](https://create.roblox.com/docs/production/analytics/custom-fields)
