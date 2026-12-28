# WireGuard VPN Tunnel Config for jade

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for jade`**. A full configuration file is already staged at **`/etc/wireguard/wg-jade.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-jade.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51856`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-jade.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
