# [SEV-2 Alert] Keepalived VRRP HA Block for jade

Automated health checks flagged **Keepalived VRRP HA Block for jade** (`NW217`) after a routine config audit.

- **Affected file:** `/etc/keepalived/conf.d/jade.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`10.60.37.254`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keepalived/conf.d/jade.conf` and remediate the faulty directive so **`10.60.37.254`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
