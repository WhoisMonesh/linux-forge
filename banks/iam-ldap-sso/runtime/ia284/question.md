# PAM Policy Drop-In: file (pam)

Configuration drift was detected during routine verification for **`PAM Policy Drop-In: file (pam)`**. A full configuration file is already staged at **`/etc/pam.d/custom-file`**.

**Requirements:**
- Inspect the existing configuration in `/etc/pam.d/custom-file` and remediate the misconfigured/drifted setting so that it enforces **`service: file`**.
- Preserve the rest of the existing file structure and verify the change before grading.
