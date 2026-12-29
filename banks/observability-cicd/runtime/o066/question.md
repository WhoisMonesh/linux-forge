# [SEV-2 Alert] GitHub Actions Workflow: tag-semver

Automated health checks flagged **GitHub Actions Workflow: tag-semver** (`O066`) after a routine config audit.

- **Affected file:** `/opt/cicd/.github/workflows/tag-semver.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`name: tag-semver`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/cicd/.github/workflows/tag-semver.yml` and remediate the faulty directive so **`name: tag-semver`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
