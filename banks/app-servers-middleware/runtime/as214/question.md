# [SEV-2 Alert] PM2 Node Cluster Config: chat (pm2)

Automated health checks flagged **PM2 Node Cluster Config: chat (pm2)** (`AS214`) after a routine config audit.

- **Affected file:** `/etc/pm2/chat.json`
- **Symptom:** Service compliance verification failed because the expected setting **`8714`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/pm2/chat.json` and remediate the faulty directive so **`8714`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
