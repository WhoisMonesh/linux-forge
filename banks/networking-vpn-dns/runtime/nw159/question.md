# [SEV-2 Alert] WireGuard VPN Tunnel Config for kernel

Automated health checks flagged **WireGuard VPN Tunnel Config for kernel** (`NW159`) after a routine config audit.

- **Affected file:** `/etc/wireguard/wg-kernel.conf`
- **Symptom:** Service compliance verification failed because the expected setting **`ListenPort = 51858`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/etc/wireguard/wg-kernel.conf` and remediate the faulty directive so **`ListenPort = 51858`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
