# [On-Call Handoff] Keepalived VRRP HA Block for oasis

Previous on-call escalated **Keepalived VRRP HA Block for oasis** (`NW235`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keepalived/conf.d/oasis.conf`
- **Goal:** Ensure **`10.60.55.254`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keepalived/conf.d/oasis.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
