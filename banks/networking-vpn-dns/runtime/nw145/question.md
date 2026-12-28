# WireGuard VPN Tunnel Config for falcon

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for falcon`**. A full configuration file is already staged at **`/etc/wireguard/wg-falcon.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-falcon.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51844`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-falcon.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
