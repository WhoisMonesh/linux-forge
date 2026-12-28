# WireGuard VPN Tunnel Config for cedar

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for cedar`**. A full configuration file is already staged at **`/etc/wireguard/wg-cedar.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-cedar.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51833`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-cedar.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
