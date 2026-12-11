# Stage 05: Automated CI/CD Pipeline with GitHub Actions

## Objective
Automate code validation, container builds, and end-to-end integration testing on every Git push using GitHub Actions.

## Pipeline Architecture (.github/workflows/ci-cd.yml)
Git Push -> Ubuntu Runner -> Python & Bash Syntax Lint -> Docker Compose Build -> Live HTTP Health Test -> Teardown

## Key DevOps Practices Applied
- Shift-Left Quality Gates: Catches Python syntax errors (`py_compile`) and Bash script issues (`bash -n`) before building containers.
- Ephemeral Integration Testing: Spins up the real multi-container stack (`web-app` + `nginx-proxy`) inside the CI runner and executes `curl -f` against `/health` to guarantee containers communicate properly.
- Guaranteed Cleanup: Uses `if: always()` on teardown steps so test resources are cleanly stopped even if an assertion fails.

## Verification
Check the **Actions** tab on GitHub (`github.com/josiya24/devops-production-journey/actions`) after pushing to confirm a green passing workflow run.
