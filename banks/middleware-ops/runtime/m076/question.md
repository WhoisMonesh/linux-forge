# [SEV-2 Alert] Raise Open File Limits for www-data

Automated health checks flagged **Raise Open File Limits for www-data** (`M076`) after a routine config audit.

- **Affected file:** `/etc/security/limits.d/www.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`www-data soft nofile 65536`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/security/limits.d/www.conf` and remediate the faulty directive so **`www-data soft nofile 65536`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
