# tmpfiles.d Cleanup Spec: file (tmpfiles)

Configuration drift was detected during routine verification for **`tmpfiles.d Cleanup Spec: file (tmpfiles)`**. A full configuration file is already staged at **`/etc/tmpfiles.d/file.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/tmpfiles.d/file.conf` and remediate the misconfigured/drifted setting so that it enforces **`/run/file`**.
- Preserve the rest of the existing file structure and verify the change before grading.
