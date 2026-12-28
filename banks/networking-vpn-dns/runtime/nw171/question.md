# WireGuard VPN Tunnel Config for nexus

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for nexus`**. A full configuration file is already staged at **`/etc/wireguard/wg-nexus.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-nexus.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51870`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-nexus.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
