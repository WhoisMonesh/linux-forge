# WireGuard VPN Tunnel Config for kernel

Configuration drift was detected during routine verification for **`WireGuard VPN Tunnel Config for kernel`**. A full configuration file is already staged at **`/etc/wireguard/wg-kernel.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/wireguard/wg-kernel.conf` and remediate the misconfigured/drifted setting so that it enforces **`ListenPort = 51858`**.
- Enforce strict file permissions `0600` on `/etc/wireguard/wg-kernel.conf`.
- Preserve the rest of the existing file structure and verify the change before grading.
