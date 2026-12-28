# WireGuard VPN Tunnel Config for lantern

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for lantern`**. A full configuration file is already staged at **`/etc/wireguard/wg-lantern.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-lantern.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51860`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-lantern.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
