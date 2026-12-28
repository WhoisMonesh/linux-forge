# WireGuard VPN Tunnel Config for nimbus

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for nimbus`**. A full configuration file is already staged at **`/etc/wireguard/wg-nimbus.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-nimbus.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51871`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-nimbus.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
