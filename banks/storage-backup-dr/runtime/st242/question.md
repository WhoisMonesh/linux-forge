# Samba Share Block: key (smb)

Configuration drift was detected during routine verification for **`Samba Share Block: key (smb)`**. A full configuration file is already staged at **`/etc/samba/conf.d/key.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/samba/conf.d/key.conf` and remediate the misconfigured/drifted setting so that it enforces **`path = /srv/smb/key`**.
- Preserve the rest of the existing file structure and verify the change before grading.
