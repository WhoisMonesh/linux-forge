# [SEV-2 Alert] PM2 Node Cluster Config: cdn (pm2)

Automated health checks flagged **PM2 Node Cluster Config: cdn (pm2)** (`AS213`) after a routine config audit.

- **Affected file:** `/etc/pm2/cdn.json`
- **Symptom:** Service compliance verification failed because the expected setting **`8713`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pm2/cdn.json` and remediate the faulty directive so **`8713`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
