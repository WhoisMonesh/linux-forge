# WireGuard VPN Tunnel Config for onyx

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for onyx`**. A full configuration file is already staged at **`/etc/wireguard/wg-onyx.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-onyx.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51875`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-onyx.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
