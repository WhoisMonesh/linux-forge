# WireGuard VPN Tunnel Config for forge

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for forge`**. A full configuration file is already staged at **`/etc/wireguard/wg-forge.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-forge.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51847`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-forge.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
