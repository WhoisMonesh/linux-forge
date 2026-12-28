# WireGuard VPN Tunnel Config for edge

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for edge`**. A full configuration file is already staged at **`/etc/wireguard/wg-edge.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-edge.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51842`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-edge.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
