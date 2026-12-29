# [SEV-2 Alert] WireGuard VPN Tunnel Config for meadow

Automated health checks flagged **WireGuard VPN Tunnel Config for meadow** (`NW167`) after a routine config audit.

- **Affected file:** `/etc/wireguard/wg-meadow.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenPort = 51866`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/wireguard/wg-meadow.conf` and remediate the faulty directive so **`ListenPort = 51866`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
