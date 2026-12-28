# WireGuard VPN Tunnel Config for granite

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for granite`**. A full configuration file is already staged at **`/etc/wireguard/wg-granite.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-granite.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51851`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-granite.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
