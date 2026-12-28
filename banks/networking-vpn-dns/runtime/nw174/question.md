# WireGuard VPN Tunnel Config for nova

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for nova`**. A full configuration file is already staged at **`/etc/wireguard/wg-nova.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-nova.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51873`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-nova.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
