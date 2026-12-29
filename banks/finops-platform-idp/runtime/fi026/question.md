# [SEV-2 Alert] Backstage Component YAML: cron (backstage)

Automated health checks flagged **Backstage Component YAML: cron (backstage)** (`FI026`) after a routine config audit.

- **Affected file:** `/opt/idp/backstage/cron.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`owner: team-cron`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/backstage/cron.yaml` and remediate the faulty directive so **`owner: team-cron`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
