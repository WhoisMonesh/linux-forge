# [SEV-2 Alert] PM2 Node Cluster Config: catalog (pm2)

Automated health checks flagged **PM2 Node Cluster Config: catalog (pm2)** (`AS212`) after a routine config audit.

- **Affected file:** `/etc/pm2/catalog.json`
- **Symptom:** Service compliance verification failed because the expected setting **`8712`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pm2/catalog.json` and remediate the faulty directive so **`8712`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
