# WireGuard VPN Tunnel Config for cobalt

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for cobalt`**. A full configuration file is already staged at **`/etc/wireguard/wg-cobalt.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-cobalt.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51836`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-cobalt.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
