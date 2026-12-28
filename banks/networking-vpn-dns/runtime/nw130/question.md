# WireGuard VPN Tunnel Config for atlas

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for atlas`**. A full configuration file is already staged at **`/etc/wireguard/wg-atlas.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-atlas.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51829`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-atlas.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
