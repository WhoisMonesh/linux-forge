# [On-Call Handoff] WireGuard VPN Tunnel Config for nova

Previous on-call escalated **WireGuard VPN Tunnel Config for nova** (`NW174`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/wireguard/wg-nova.conf`
- **Goal:** Ensure **`ListenPort = 51873`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/wireguard/wg-nova.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
