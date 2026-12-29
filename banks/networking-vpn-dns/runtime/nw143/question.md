# [SEV-2 Alert] WireGuard VPN Tunnel Config for edge

Automated health checks flagged **WireGuard VPN Tunnel Config for edge** (`NW143`) after a routine config audit.

- **Affected file:** `/etc/wireguard/wg-edge.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenPort = 51842`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/wireguard/wg-edge.conf` and remediate the faulty directive so **`ListenPort = 51842`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
