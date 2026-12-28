# WireGuard VPN Tunnel Config for alpha

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for alpha`**. A full configuration file is already staged at **`/etc/wireguard/wg-alpha.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-alpha.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51820`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-alpha.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
