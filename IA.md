# Activité IA 

## Outil utilisé
Nom de l'IA : ChatGpt (GPT -6)

## Prompt
Propose une architecture CI/CD pour une petite API de tickets.

## Résumé de la réponse
l'architecture proposée repose sur GitHub et GitHub Actions pour gérer automatiquement le code et les étapes CI/CD. A chaque modification du code , des tests sont exécutés pour détecter les erreurs . Si les tests réussissent , Docker construit une image de l'application qui est ensuite déployée sur un serveur Linux. PostfreSQL est utilisé pour stocker les données des tickets. Cette architecture permet de gagner du temps, de limiter les erreurs et de facilité les mises à jour.

## Hypothèses non justifiées
1. Hypothèse : l'API sera développée avec Python et FastAPI
Ma proposition: le langage et le framework doivent etre choisis selon les compétences de l'équîpe et les exigences du projet .

2. Hypothèse : Le projet utilisera Github Actions et Docker Hub.
Ma proposition : On pouurait aussi utiliser GitLab CI/CD ou Jenkins, ainsi qu'un autre registre d'images selon les besoins.

3. Hypothèse : L'application sera hébergée sur un VPS LINUX avec PostgreSQL.
Ma proposition : Il faut d'abord connaitre le budget, le nombre de users et les besoins en hébergement avant de choisir le serveur et la base de données.


## TP 2 · Relecture de rapport.sh

Outil : Claude.IA · Prompt : « Relis ce script Bash. Liste ses problèmes de robustesse et de sécurité, du plus grave au moins grave, et propose une version corrigée. »

| Suggestion de l'IA | Test effectué | Avant | Après | Gardée ? |
|--------------------|---------------|-------|-------|----------|
| Retirer le jeton en dur | `grep API_TOKEN scripts/rapport.sh` | jeton visible | aucun résultat | oui |
| Passer à Bash et `[[ ]]` | exécution sous `sh` | `unexpected operator` | plus d'erreur | oui |
| Vérifier l'argument, `exit 2` | `./scripts/rapport.sh; echo $?` | code 0, rapport écrit dans `~` | usage affiché, code 2 | oui |
| Variables entre guillemets | `./scripts/rapport.sh "/tmp/mon dossier"` | `cd: can't cd to /tmp/mon` | rapport correct | oui |
| Boucle sur le motif au lieu de `$(ls *.py)` | dossier sans `.py` | erreur `ls` | pas d'erreur | oui |
| `set -euo pipefail` | dossier inexistant | continue, code 0 | arrêt, code 2 | oui |

Suggestion contestée : [décris une suggestion fausse, inutile ou dangereuse, et pourquoi. Si aucune : explique comment tu l'as vérifié.]

Le jeton doit vivre dans une variable d'environnement ou un secret de CI, jamais dans le dépôt.
