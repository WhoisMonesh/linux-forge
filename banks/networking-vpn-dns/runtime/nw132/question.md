# WireGuard VPN Tunnel Config for bridge

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for bridge`**. A full configuration file is already staged at **`/etc/wireguard/wg-bridge.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-bridge.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51831`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-bridge.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
