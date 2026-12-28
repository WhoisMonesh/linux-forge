# WireGuard VPN Tunnel Config for node

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for node`**. A full configuration file is already staged at **`/etc/wireguard/wg-node.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-node.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51872`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-node.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
