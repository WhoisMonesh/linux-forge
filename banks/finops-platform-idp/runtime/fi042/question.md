# [SEV-2 Alert] Backstage Component YAML: geo (backstage)

Automated health checks flagged **Backstage Component YAML: geo (backstage)** (`FI042`) after a routine config audit.

- **Affected file:** `/opt/idp/backstage/geo.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`owner: team-geo`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/backstage/geo.yaml` and remediate the faulty directive so **`owner: team-geo`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
