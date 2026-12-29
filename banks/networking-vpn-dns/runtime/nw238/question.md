# [SEV-2 Alert] Keepalived VRRP HA Block for origin

Automated health checks flagged **Keepalived VRRP HA Block for origin** (`NW238`) after a routine config audit.

- **Affected file:** `/etc/keepalived/conf.d/origin.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`10.60.58.254`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keepalived/conf.d/origin.conf` and remediate the faulty directive so **`10.60.58.254`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
