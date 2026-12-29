# [SEV-2 Alert] WireGuard VPN Tunnel Config for apex

Automated health checks flagged **WireGuard VPN Tunnel Config for apex** (`NW129`) after a routine config audit.

- **Affected file:** `/etc/wireguard/wg-apex.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenPort = 51828`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/wireguard/wg-apex.conf` and remediate the faulty directive so **`ListenPort = 51828`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
