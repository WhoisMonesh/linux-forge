# WireGuard VPN Tunnel Config for peak

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for peak`**. A full configuration file is already staged at **`/etc/wireguard/wg-peak.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-peak.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51879`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-peak.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
