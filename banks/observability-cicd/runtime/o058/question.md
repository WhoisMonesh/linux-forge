# [SEV-2 Alert] GitHub Actions Workflow: sast-semgrep

Automated health checks flagged **GitHub Actions Workflow: sast-semgrep** (`O058`) after a routine config audit.

- **Affected file:** `/opt/cicd/.github/workflows/sast-semgrep.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: sast-semgrep`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cicd/.github/workflows/sast-semgrep.yml` and remediate the faulty directive so **`name: sast-semgrep`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
