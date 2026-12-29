# [SEV-2 Alert] PM2 Node Cluster Config: feed (pm2)

Automated health checks flagged **PM2 Node Cluster Config: feed (pm2)** (`AS227`) after a routine config audit.

- **Affected file:** `/etc/pm2/feed.json`
- **Symptom:** Service compliance verification failed because the expected setting **`8727`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pm2/feed.json` and remediate the faulty directive so **`8727`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
