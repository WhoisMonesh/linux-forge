# [On-Call Handoff] WireGuard VPN Tunnel Config for alpha

Previous on-call escalated **WireGuard VPN Tunnel Config for alpha** (`NW121`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/wireguard/wg-alpha.conf`
- **Goal:** Ensure **`ListenPort = 51820`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/wireguard/wg-alpha.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
