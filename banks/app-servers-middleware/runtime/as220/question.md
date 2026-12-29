# [SEV-2 Alert] PM2 Node Cluster Config: data (pm2)

Automated health checks flagged **PM2 Node Cluster Config: data (pm2)** (`AS220`) after a routine config audit.

- **Affected file:** `/etc/pm2/data.json`
- **Symptom:** Service compliance verification failed because the expected setting **`8720`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pm2/data.json` and remediate the faulty directive so **`8720`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
