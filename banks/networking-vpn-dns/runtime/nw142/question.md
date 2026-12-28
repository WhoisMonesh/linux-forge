# WireGuard VPN Tunnel Config for echo

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for echo`**. A full configuration file is already staged at **`/etc/wireguard/wg-echo.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-echo.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51841`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-echo.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
