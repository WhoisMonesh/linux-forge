# WireGuard VPN Tunnel Config for iron

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for iron`**. A full configuration file is already staged at **`/etc/wireguard/wg-iron.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-iron.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51855`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-iron.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
