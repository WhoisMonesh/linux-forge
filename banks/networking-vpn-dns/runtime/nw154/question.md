# WireGuard VPN Tunnel Config for helix

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for helix`**. A full configuration file is already staged at **`/etc/wireguard/wg-helix.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-helix.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51853`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-helix.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
