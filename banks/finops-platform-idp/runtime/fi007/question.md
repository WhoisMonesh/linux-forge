# [SEV-2 Alert] Backstage Component YAML: auth (backstage)

Automated health checks flagged **Backstage Component YAML: auth (backstage)** (`FI007`) after a routine config audit.

- **Affected file:** `/opt/idp/backstage/auth.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`owner: team-auth`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/backstage/auth.yaml` and remediate the faulty directive so **`owner: team-auth`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
