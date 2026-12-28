# tmpfiles.d Cleanup Spec: key (tmpfiles)

Configuration drift was detected during routine verification for **`tmpfiles.d Cleanup Spec: key (tmpfiles)`**. A full configuration file is already staged at **`/etc/tmpfiles.d/key.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/tmpfiles.d/key.conf` and remediate the misconfigured/drifted setting so that it enforces **`/run/key`**.
- Preserve the rest of the existing file structure and verify the change before grading.
