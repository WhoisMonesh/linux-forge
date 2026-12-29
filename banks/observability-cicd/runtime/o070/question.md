# [SEV-2 Alert] GitHub Actions Workflow: pr-preview

Automated health checks flagged **GitHub Actions Workflow: pr-preview** (`O070`) after a routine config audit.

- **Affected file:** `/opt/cicd/.github/workflows/pr-preview.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: pr-preview`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cicd/.github/workflows/pr-preview.yml` and remediate the faulty directive so **`name: pr-preview`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
