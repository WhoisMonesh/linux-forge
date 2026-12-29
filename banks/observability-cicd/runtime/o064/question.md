# [SEV-2 Alert] GitHub Actions Workflow: blue-green-cutover

Automated health checks flagged **GitHub Actions Workflow: blue-green-cutover** (`O064`) after a routine config audit.

- **Affected file:** `/opt/cicd/.github/workflows/blue-green-cutover.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: blue-green-cutover`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cicd/.github/workflows/blue-green-cutover.yml` and remediate the faulty directive so **`name: blue-green-cutover`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
