# WireGuard VPN Tunnel Config for beacon

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for beacon`**. A full configuration file is already staged at **`/etc/wireguard/wg-beacon.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-beacon.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51830`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-beacon.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
