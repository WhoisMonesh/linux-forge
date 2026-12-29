# [SEV-2 Alert] Backstage Component YAML: evt (backstage)

Automated health checks flagged **Backstage Component YAML: evt (backstage)** (`FI033`) after a routine config audit.

- **Affected file:** `/opt/idp/backstage/evt.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`owner: team-evt`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/backstage/evt.yaml` and remediate the faulty directive so **`owner: team-evt`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
