# WireGuard VPN Tunnel Config for jet

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for jet`**. A full configuration file is already staged at **`/etc/wireguard/wg-jet.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-jet.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51857`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-jet.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
