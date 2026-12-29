# [SEV-2 Alert] Redis Hardening: auth (redis)

Automated health checks flagged **Redis Hardening: auth (redis)** (`DB107`) after a routine config audit.

- **Affected file:** `/etc/redis/conf.d/auth.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`bind 127.0.0.1`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/redis/conf.d/auth.conf` and remediate the faulty directive so **`bind 127.0.0.1`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
