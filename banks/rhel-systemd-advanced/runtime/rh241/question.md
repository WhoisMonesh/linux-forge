# tmpfiles.d Cleanup Spec: job (tmpfiles)

Configuration drift was detected during routine verification for **`tmpfiles.d Cleanup Spec: job (tmpfiles)`**. A full configuration file is already staged at **`/etc/tmpfiles.d/job.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/tmpfiles.d/job.conf` and remediate the misconfigured/drifted setting so that it enforces **`/run/job`**.
- Preserve the rest of the existing file structure and verify the change before grading.
