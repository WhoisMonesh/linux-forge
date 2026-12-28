# WireGuard VPN Tunnel Config for flare

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for flare`**. A full configuration file is already staged at **`/etc/wireguard/wg-flare.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-flare.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51846`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-flare.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
