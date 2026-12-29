# [SEV-2 Alert] 15-Minute Queue Depth Check Cron

Automated health checks flagged **15-Minute Queue Depth Check Cron** (`M088`) after a routine config audit.

- **Affected file:** `/etc/cron.d/queue-depth`
- **Symptom:** Service compliance verification failed because the expected setting **`*/15 * * * * root /usr/local/bin/queue-depth.sh`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/cron.d/queue-depth` and remediate the faulty directive so **`*/15 * * * * root /usr/local/bin/queue-depth.sh`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
