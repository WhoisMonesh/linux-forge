# WireGuard VPN Tunnel Config for delta

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for delta`**. A full configuration file is already staged at **`/etc/wireguard/wg-delta.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-delta.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51823`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-delta.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
