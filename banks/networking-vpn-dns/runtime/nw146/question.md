# WireGuard VPN Tunnel Config for fiber

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for fiber`**. A full configuration file is already staged at **`/etc/wireguard/wg-fiber.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-fiber.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51845`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-fiber.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
