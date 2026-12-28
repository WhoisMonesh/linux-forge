# WireGuard VPN Tunnel Config for drift

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for drift`**. A full configuration file is already staged at **`/etc/wireguard/wg-drift.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-drift.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51840`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-drift.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
