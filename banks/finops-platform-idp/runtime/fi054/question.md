# [SEV-2 Alert] Backstage Component YAML: inv (backstage)

Automated health checks flagged **Backstage Component YAML: inv (backstage)** (`FI054`) after a routine config audit.

- **Affected file:** `/opt/idp/backstage/inv.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`owner: team-inv`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/backstage/inv.yaml` and remediate the faulty directive so **`owner: team-inv`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
