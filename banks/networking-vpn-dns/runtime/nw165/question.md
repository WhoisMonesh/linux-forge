# WireGuard VPN Tunnel Config for lunar

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for lunar`**. A full configuration file is already staged at **`/etc/wireguard/wg-lunar.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-lunar.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51864`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-lunar.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
