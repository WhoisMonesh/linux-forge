# [SEV-2 Alert] Backstage Component YAML: docs (backstage)

Automated health checks flagged **Backstage Component YAML: docs (backstage)** (`FI030`) after a routine config audit.

- **Affected file:** `/opt/idp/backstage/docs.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`owner: team-docs`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/backstage/docs.yaml` and remediate the faulty directive so **`owner: team-docs`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
