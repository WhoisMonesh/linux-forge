# WireGuard VPN Tunnel Config for gamma

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for gamma`**. A full configuration file is already staged at **`/etc/wireguard/wg-gamma.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-gamma.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51822`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-gamma.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
