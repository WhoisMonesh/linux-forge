# [On-Call Handoff] WireGuard VPN Tunnel Config for lantern

Previous on-call escalated **WireGuard VPN Tunnel Config for lantern** (`NW161`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/wireguard/wg-lantern.conf`
- **Goal:** Ensure **`ListenPort = 51860`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/wireguard/wg-lantern.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
