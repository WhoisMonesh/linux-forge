# [On-Call Handoff] Keepalived VRRP HA Block for apex

Previous on-call escalated **Keepalived VRRP HA Block for apex** (`NW189`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keepalived/conf.d/apex.conf`
- **Goal:** Ensure **`10.60.9.254`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keepalived/conf.d/apex.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
