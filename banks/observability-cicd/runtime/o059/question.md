# [SEV-2 Alert] GitHub Actions Workflow: secret-gitleaks

Automated health checks flagged **GitHub Actions Workflow: secret-gitleaks** (`O059`) after a routine config audit.

- **Affected file:** `/opt/cicd/.github/workflows/secret-gitleaks.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: secret-gitleaks`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cicd/.github/workflows/secret-gitleaks.yml` and remediate the faulty directive so **`name: secret-gitleaks`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
