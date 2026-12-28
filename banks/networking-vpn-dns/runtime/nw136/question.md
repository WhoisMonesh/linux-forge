# WireGuard VPN Tunnel Config for cloud

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for cloud`**. A full configuration file is already staged at **`/etc/wireguard/wg-cloud.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-cloud.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51835`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-cloud.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
