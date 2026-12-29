# [SEV-2 Alert] Backstage Component YAML: adm (backstage)

Automated health checks flagged **Backstage Component YAML: adm (backstage)** (`FI002`) after a routine config audit.

- **Affected file:** `/opt/idp/backstage/adm.yaml`
- **Symptom:** Service compliance verification failed because the expected setting **`owner: team-adm`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/idp/backstage/adm.yaml` and remediate the faulty directive so **`owner: team-adm`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
