# WireGuard VPN Tunnel Config for harbor

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for harbor`**. A full configuration file is already staged at **`/etc/wireguard/wg-harbor.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-harbor.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51852`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-harbor.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
