# WireGuard VPN Tunnel Config for oasis

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for oasis`**. A full configuration file is already staged at **`/etc/wireguard/wg-oasis.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-oasis.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51874`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-oasis.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
