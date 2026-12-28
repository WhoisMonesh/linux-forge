# WireGuard VPN Tunnel Config for crown

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for crown`**. A full configuration file is already staged at **`/etc/wireguard/wg-crown.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-crown.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51839`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-crown.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
