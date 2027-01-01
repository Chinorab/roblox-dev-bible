# Contrôles reproductibles

Depuis la racine du dépôt, hors ligne :

```sh
python tools/bible.py check
python -B -m unittest discover -s tests -v
```

Le premier contrôle vérifie les en-têtes au format du projet, les chemins locaux des fiches, leurs entrées au sommaire et la présence des références dans les index du dépôt. Il ne teste pas le statut HTTP. Les tests Python passent par la vraie ligne de commande et copient vers des dossiers temporaires, sans modifier la configuration d’un agent.

Avec les exécutables [Luau](https://github.com/luau-lang/luau/releases) dans le PATH (version utilisée pour la première vérification : 0.751) :

```sh
luau tests/rules.luau
luau-analyze tests/rules.luau
python tools/compile.py
```

- **Exécution** : 38 contrôles des règles pures (placement, stagnation, budget réseau, classement, évolution de schéma, reçu, apparition, particules).
- **Analyse** : typage des tests Luau et des modules purs chargés. Les classes Roblox de Studio ne sont pas définies par l’analyseur autonome.
- **Compilation** : passage de tous les .luau des dossiers skills, examples et tests dans luau-compile. N’exécute aucune API Studio.

## Restent à valider dans Studio

| Scène | Protocole | Preuve recherchée |
| :-- | :-- | :-- |
| [Camp](../examples/camp/README.md) | Deux fenêtres, une case convoitée | Une réservation, refus expliqué, kit du second conservé. |
| [Prise R15](../skills/rbx-ik/SKILL.md) | Deux gabarits, prise et dépose | Main stable, coude naturel, aucun contrôle oublié. |
| [Pas](../skills/rbx-pas/SKILL.md) | Deux matériaux, saut, écouteur distant | Un son par contact, rien en l’air. |
| [Mobile](../skills/rbx-mobile/SKILL.md) | Orientation et saisie sur téléphone | Cibles atteignables et mémoire stable après plusieurs tours. |

Consigne la version Studio, le scénario, les mesures et la limite du test. Aucun test local ne remplace la vérification d’une expérience publiée. Les achats réels et comptes de production ne sont pas nécessaires pour la suite locale.

Les tests de paquet comparent chaque source du lieu XML au fichier Luau correspondant, les positions de départ, les liens locaux et les repères vidéo. Après une modification, reconstruire le lieu ou l’index concerné avant de relancer les contrôles. Ces tests ne simulent ni la caméra ni les collisions dans le moteur.
