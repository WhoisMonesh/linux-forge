# WireGuard VPN Tunnel Config for cipher

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for cipher`**. A full configuration file is already staged at **`/etc/wireguard/wg-cipher.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-cipher.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51834`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-cipher.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
