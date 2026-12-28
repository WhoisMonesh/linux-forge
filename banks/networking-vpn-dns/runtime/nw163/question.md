# WireGuard VPN Tunnel Config for legacy

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for legacy`**. A full configuration file is already staged at **`/etc/wireguard/wg-legacy.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-legacy.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51862`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-legacy.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
