# WireGuard VPN Tunnel Config for fusion

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for fusion`**. A full configuration file is already staged at **`/etc/wireguard/wg-fusion.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-fusion.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51849`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-fusion.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
