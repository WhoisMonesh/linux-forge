# WireGuard VPN Tunnel Config for origin

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for origin`**. A full configuration file is already staged at **`/etc/wireguard/wg-origin.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-origin.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51877`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-origin.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
