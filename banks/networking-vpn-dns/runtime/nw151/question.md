# [On-Call Handoff] WireGuard VPN Tunnel Config for glide

Previous on-call escalated **WireGuard VPN Tunnel Config for glide** (`NW151`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/wireguard/wg-glide.conf`
- **Goal:** Ensure **`ListenPort = 51850`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/wireguard/wg-glide.conf` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
