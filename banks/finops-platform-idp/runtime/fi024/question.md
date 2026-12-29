# [SEV-2 Alert] Backstage Component YAML: core (backstage)

Automated health checks flagged **Backstage Component YAML: core (backstage)** (`FI024`) after a routine config audit.

- **Affected file:** `/opt/idp/backstage/core.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`owner: team-core`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/backstage/core.yaml` and remediate the faulty directive so **`owner: team-core`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
