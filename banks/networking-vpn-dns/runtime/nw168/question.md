# WireGuard VPN Tunnel Config for mercury

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for mercury`**. A full configuration file is already staged at **`/etc/wireguard/wg-mercury.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-mercury.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51867`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-mercury.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
