---
name: rbx-langues
description: "Préparer l’interface Roblox à la localisation dynamique et aux langues plus longues que la langue source."
---

# Traduire sans casser les variables

> « Le texte de victoire en anglais ne tient plus en français. »

## Intervention

1. Inventorie les phrases dynamiques, noms propres et textes incorporés aux images. Donne une clé stable par sens et un contexte au traducteur. Préfère une phrase à paramètres à plusieurs fragments concaténés.
2. Obtiens le traducteur de façon protégée depuis le client. Prévois une phrase source lisible avant la réponse et en cas d’échec ; ne laisse jamais une clé brute comme seul bouton de sortie.
3. Utilise Translator:FormatByKey avec les arguments nommés de la table. Teste les formes nécessaires au singulier et au pluriel. Évite de traduire automatiquement deux fois un texte déjà formaté.
4. Mesure les conteneurs après traduction. Élargis ou replie les lignes sans déplacer les commandes essentielles derrière un élément fixe.

**Piège :** L’ordre des paramètres change selon la langue ; ne colle pas le nombre devant un fragment traduit.

## Preuve attendue

Fournis les rendus pour 0, 1 et 12 objets, une traduction absente et un prénom long. Rejoue l’ouverture de fenêtre si le traducteur arrive tard.

## Ressources

- [Roblox · localize-with-scripting](https://create.roblox.com/docs/production/localization/localize-with-scripting)
- [Roblox · translate-dynamic-content](https://create.roblox.com/docs/production/localization/translate-dynamic-content)
