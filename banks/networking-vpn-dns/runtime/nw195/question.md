# [SEV-2 Alert] Keepalived VRRP HA Block for cipher

Automated health checks flagged **Keepalived VRRP HA Block for cipher** (`NW195`) after a routine config audit.

- **Affected file:** `/etc/keepalived/conf.d/cipher.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`10.60.15.254`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/keepalived/conf.d/cipher.conf` and remediate the faulty directive so **`10.60.15.254`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
