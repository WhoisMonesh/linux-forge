# [SEV-2 Alert] PM2 Node Cluster Config: export (pm2)

Automated health checks flagged **PM2 Node Cluster Config: export (pm2)** (`AS226`) after a routine config audit.

- **Affected file:** `/etc/pm2/export.json`
- **Symptom:** Service compliance verification failed because the expected setting **`8726`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pm2/export.json` and remediate the faulty directive so **`8726`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
