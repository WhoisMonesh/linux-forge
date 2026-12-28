# WireGuard VPN Tunnel Config for oxide

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for oxide`**. A full configuration file is already staged at **`/etc/wireguard/wg-oxide.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-oxide.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51878`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-oxide.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
