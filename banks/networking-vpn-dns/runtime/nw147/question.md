# [On-Call Handoff] WireGuard VPN Tunnel Config for flare

Previous on-call escalated **WireGuard VPN Tunnel Config for flare** (`NW147`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/wireguard/wg-flare.conf`
- **Goal:** Ensure **`ListenPort = 51846`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/wireguard/wg-flare.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
