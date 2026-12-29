# [SEV-2 Alert] WireGuard VPN Tunnel Config for atlas

Automated health checks flagged **WireGuard VPN Tunnel Config for atlas** (`NW130`) after a routine config audit.

- **Affected file:** `/etc/wireguard/wg-atlas.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenPort = 51829`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/wireguard/wg-atlas.conf` and remediate the faulty directive so **`ListenPort = 51829`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
