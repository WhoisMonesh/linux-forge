# [SEV-2 Alert] Redis Hardening: flags (redis)

Automated health checks flagged **Redis Hardening: flags (redis)** (`DB130`) after a routine config audit.

- **Affected file:** `/etc/redis/conf.d/flags.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`bind 127.0.0.1`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/redis/conf.d/flags.conf` and remediate the faulty directive so **`bind 127.0.0.1`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
