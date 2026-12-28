# WireGuard VPN Tunnel Config for beta

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for beta`**. A full configuration file is already staged at **`/etc/wireguard/wg-beta.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-beta.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51821`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-beta.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
