# [On-Call Handoff] WireGuard VPN Tunnel Config for lunar

Previous on-call escalated **WireGuard VPN Tunnel Config for lunar** (`NW165`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/wireguard/wg-lunar.conf`
- **Goal:** Ensure **`ListenPort = 51864`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/wireguard/wg-lunar.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
