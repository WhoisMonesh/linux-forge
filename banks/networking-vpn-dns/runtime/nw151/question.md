# WireGuard VPN Tunnel Config for glide

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for glide`**. A full configuration file is already staged at **`/etc/wireguard/wg-glide.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-glide.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51850`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-glide.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
