# tmpfiles.d Cleanup Spec: kiosk (tmpfiles)

Configuration drift was detected during routine verification for **`tmpfiles.d Cleanup Spec: kiosk (tmpfiles)`**. A full configuration file is already staged at **`/etc/tmpfiles.d/kiosk.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/tmpfiles.d/kiosk.conf` and remediate the misconfigured/drifted setting so that it enforces **`/run/kiosk`**.
- Preserve the rest of the existing file structure and verify the change before grading.
