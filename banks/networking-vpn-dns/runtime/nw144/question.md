# WireGuard VPN Tunnel Config for ember

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for ember`**. A full configuration file is already staged at **`/etc/wireguard/wg-ember.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-ember.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51843`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-ember.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
