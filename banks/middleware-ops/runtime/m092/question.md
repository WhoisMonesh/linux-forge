# [SEV-2 Alert] Weekly Security Baseline Scan Cron

Automated health checks flagged **Weekly Security Baseline Scan Cron** (`M092`) after a routine config audit.

- **Affected file:** `/etc/cron.d/sec-scan`
- **Symptom:** Service compliance verification failed because the expected setting **`0 2 * * 0 root /usr/local/bin/sec-scan.sh`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/cron.d/sec-scan` and remediate the faulty directive so **`0 2 * * 0 root /usr/local/bin/sec-scan.sh`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
