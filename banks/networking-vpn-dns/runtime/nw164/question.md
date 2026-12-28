# WireGuard VPN Tunnel Config for lens

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for lens`**. A full configuration file is already staged at **`/etc/wireguard/wg-lens.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-lens.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51863`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-lens.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
