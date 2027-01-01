---
name: rbx-debug
description: "Utiliser Output, les points d’arrêt et la pile d’appels pour isoler une régression Luau reproductible."
---

# Retrouver la première divergence

> « Le bouton de relance disparaît une partie sur trois. »

## Intervention

1. Fixe une suite d’actions et un état de départ. Sur une copie de test, compare une exécution réussie et une en échec.
2. Filtre Output par contexte serveur ou client. Place une trace courte autour des trois frontières : événement source, écriture d’état, rendu. Note numéro de partie et ordre local sans données sensibles.
3. Pose un point d’arrêt conditionnel sur la première écriture divergente. Inspecte les variables locales et remonte la pile ; vérifie les valeurs capturées par les callbacks.
4. Si le défaut disparaît en pause, utilise plutôt des traces en mémoire de taille bornée. Corrige seulement la première rupture puis retire les traces temporaires.

**Piège :** La dernière erreur visible peut être la conséquence d’une initialisation ratée beaucoup plus tôt.

## Preuve attendue

Livre les étapes minimales, l’invariant rompu et le nombre d’échecs avant/après sur la même série. Conserve une vérification qui échouait avant le correctif.

## Ressources

- [Roblox · debugging](https://create.roblox.com/docs/studio/debugging)
- [Roblox · output](https://create.roblox.com/docs/studio/output)
