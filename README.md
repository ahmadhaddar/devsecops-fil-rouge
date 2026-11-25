# Cantine · projet fil rouge du cours DevSecOps

Cantine est une petite API Flask qui sert les menus d'une cantine scolaire. Elle est livrée avec tout ce qui la fabrique et la déploie : un Dockerfile, un workflow GitHub Actions, du Terraform pour AWS et un manifeste Kubernetes.

**Ce projet est volontairement vulnérable.** Chaque fichier contient des failles, que vous allez trouver puis corriger, maillon par maillon, pendant le cours.

> **Règle d'or.** Le dépôt contient de faux secrets et du code dangereux à des fins pédagogiques. Ne déployez jamais ce projet sur un compte réel, n'installez jamais les dépendances de la branche `pr-malveillante`, et n'attaquez que votre propre environnement local.

## Contenu

| Maillon | Fichier |
| --- | --- |
| Code | `app/app.py`, `tests/test_app.py` |
| Dépendances | `app/requirements.txt` |
| Build | `.github/workflows/ci.yml` |
| Artefact | `Dockerfile` |
| Infrastructure | `infra/main.tf` |
| Déploiement et exécution | `k8s/deployment.yaml` |

## Démarrer

1. Forkez ce dépôt sur votre compte GitHub **en décochant « Copy the main branch only »**, puis clonez votre fork.
2. Lancez l'application :
   ```bash
   docker build -t cantine:v1 .
   docker run --rm -p 5000:5000 cantine:v1
   ```
3. Ouvrez http://localhost:5000/health puis http://localhost:5000/menus?day=lundi.

Les énoncés des TP sont donnés en séance.

## Prérequis

Docker, Git, kind, kubectl et Helm, ainsi qu'un compte GitHub. Tous les outils de sécurité (gitleaks, Semgrep, Trivy, Hadolint, Checkov, cosign) tournent dans des conteneurs : rien d'autre à installer.
