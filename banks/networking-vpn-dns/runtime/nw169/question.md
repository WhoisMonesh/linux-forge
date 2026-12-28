# WireGuard VPN Tunnel Config for mesh

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for mesh`**. A full configuration file is already staged at **`/etc/wireguard/wg-mesh.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-mesh.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51868`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-mesh.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
