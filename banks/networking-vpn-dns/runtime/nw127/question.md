# WireGuard VPN Tunnel Config for theta

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for theta`**. A full configuration file is already staged at **`/etc/wireguard/wg-theta.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-theta.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51826`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-theta.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
