# WireGuard VPN Tunnel Config for meteor

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for meteor`**. A full configuration file is already staged at **`/etc/wireguard/wg-meteor.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-meteor.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51869`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-meteor.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
