# [SEV-2 Alert] WireGuard VPN Tunnel Config for epsilon

Automated health checks flagged **WireGuard VPN Tunnel Config for epsilon** (`NW125`) after a routine config audit.

- **Affected file:** `/etc/wireguard/wg-epsilon.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenPort = 51824`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/wireguard/wg-epsilon.conf` and remediate the faulty directive so **`ListenPort = 51824`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
