# [SEV-2 Alert] WireGuard VPN Tunnel Config for zeta

Automated health checks flagged **WireGuard VPN Tunnel Config for zeta** (`NW126`) after a routine config audit.

- **Affected file:** `/etc/wireguard/wg-zeta.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenPort = 51825`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/wireguard/wg-zeta.conf` and remediate the faulty directive so **`ListenPort = 51825`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
