# WireGuard VPN Tunnel Config for meadow

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for meadow`**. A full configuration file is already staged at **`/etc/wireguard/wg-meadow.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-meadow.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51866`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-meadow.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
