# Pipeline TicketDesk

commit -> push -> GitHub Actions (tests) -> [build image] -> [déploiement] -> [supervision]

| Étape | Automatisée aujourd'hui ? | Outil ou séance où on l'ajoutera |
|---|---|---|
| Commit et push | Oui (le push déclenche la CI) | Git / GitHub |
| Lint (style, syntaxe) | Non | Séance suivante (ruff, flake8) |
| Tests unitaires | Oui | GitHub Actions + unittest |
| Build d'une image | Non | Docker |
| Scan de sécurité | Non | Trivy, Dependabot |
| Déploiement staging / prod | Non | À voir |
| Supervision | Non | Prometheus, Grafana |
