# [On-Call Handoff] Keepalived VRRP HA Block for frost

Previous on-call escalated **Keepalived VRRP HA Block for frost** (`NW209`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/keepalived/conf.d/frost.conf`
- **Goal:** Ensure **`10.60.29.254`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/keepalived/conf.d/frost.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
