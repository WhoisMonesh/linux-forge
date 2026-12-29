# [On-Call Handoff] Keepalived VRRP HA Block for beacon

Previous on-call escalated **Keepalived VRRP HA Block for beacon** (`NW191`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keepalived/conf.d/beacon.conf`
- **Goal:** Ensure **`10.60.11.254`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keepalived/conf.d/beacon.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
