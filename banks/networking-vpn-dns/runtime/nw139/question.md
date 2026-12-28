# WireGuard VPN Tunnel Config for core

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for core`**. A full configuration file is already staged at **`/etc/wireguard/wg-core.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-core.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51838`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-core.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
