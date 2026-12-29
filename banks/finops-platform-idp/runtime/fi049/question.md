# [SEV-2 Alert] Backstage Component YAML: hr (backstage)

Automated health checks flagged **Backstage Component YAML: hr (backstage)** (`FI049`) after a routine config audit.

- **Affected file:** `/opt/idp/backstage/hr.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`owner: team-hr`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/backstage/hr.yaml` and remediate the faulty directive so **`owner: team-hr`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
