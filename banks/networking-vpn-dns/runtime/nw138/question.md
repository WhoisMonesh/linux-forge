# WireGuard VPN Tunnel Config for comet

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for comet`**. A full configuration file is already staged at **`/etc/wireguard/wg-comet.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-comet.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51837`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-comet.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
