# WireGuard VPN Tunnel Config for apex

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for apex`**. A full configuration file is already staged at **`/etc/wireguard/wg-apex.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-apex.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51828`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-apex.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
