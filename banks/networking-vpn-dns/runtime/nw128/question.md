# WireGuard VPN Tunnel Config for omega

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for omega`**. A full configuration file is already staged at **`/etc/wireguard/wg-omega.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-omega.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51827`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-omega.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
