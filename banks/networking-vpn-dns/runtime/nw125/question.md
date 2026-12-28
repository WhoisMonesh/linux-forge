# WireGuard VPN Tunnel Config for epsilon

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for epsilon`**. A full configuration file is already staged at **`/etc/wireguard/wg-epsilon.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-epsilon.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51824`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-epsilon.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
