# WireGuard VPN Tunnel Config for horizon

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for horizon`**. A full configuration file is already staged at **`/etc/wireguard/wg-horizon.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-horizon.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51854`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-horizon.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
