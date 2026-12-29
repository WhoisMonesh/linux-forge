# [SEV-2 Alert] PM2 Node Cluster Config: config (pm2)

Automated health checks flagged **PM2 Node Cluster Config: config (pm2)** (`AS217`) after a routine config audit.

- **Affected file:** `/etc/pm2/config.json`
- **Symptom:** Service compliance verification failed because the expected setting **`8717`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pm2/config.json` and remediate the faulty directive so **`8717`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
