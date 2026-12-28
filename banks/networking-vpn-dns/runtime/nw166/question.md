# WireGuard VPN Tunnel Config for matrix

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for matrix`**. A full configuration file is already staged at **`/etc/wireguard/wg-matrix.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-matrix.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51865`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-matrix.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
