# tmpfiles.d Cleanup Spec: auto (tmpfiles)

Configuration drift was detected during routine verification for **`tmpfiles.d Cleanup Spec: auto (tmpfiles)`**. A full configuration file is already staged at **`/etc/tmpfiles.d/auto.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/tmpfiles.d/auto.conf` and remediate the misconfigured/drifted setting so that it enforces **`/run/auto`**.
- Preserve the rest of the existing file structure and verify the change before grading.
