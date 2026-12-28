# WireGuard VPN Tunnel Config for carbon

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for carbon`**. A full configuration file is already staged at **`/etc/wireguard/wg-carbon.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-carbon.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51832`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-carbon.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
