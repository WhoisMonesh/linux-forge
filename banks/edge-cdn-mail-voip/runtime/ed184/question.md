# [SEV-2 Alert] Squid ACL Policy: map (squid)

Automated health checks flagged **Squid ACL Policy: map (squid)** (`ED184`) after a routine config audit.

- **Affected file:** `/etc/squid/conf.d/map.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`allow_map`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/squid/conf.d/map.conf` and remediate the faulty directive so **`allow_map`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
