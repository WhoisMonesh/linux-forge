# WireGuard VPN Tunnel Config for zeta

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for zeta`**. A full configuration file is already staged at **`/etc/wireguard/wg-zeta.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-zeta.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51825`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-zeta.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
