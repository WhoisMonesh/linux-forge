# [SEV-2 Alert] Squid ACL Policy: hook (squid)

Automated health checks flagged **Squid ACL Policy: hook (squid)** (`ED172`) after a routine config audit.

- **Affected file:** `/etc/squid/conf.d/hook.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`allow_hook`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/squid/conf.d/hook.conf` and remediate the faulty directive so **`allow_hook`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
