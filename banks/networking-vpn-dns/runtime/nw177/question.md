# WireGuard VPN Tunnel Config for orbit

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for orbit`**. A full configuration file is already staged at **`/etc/wireguard/wg-orbit.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-orbit.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51876`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-orbit.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
