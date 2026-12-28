# PAM Policy Drop-In: key (pam)

Configuration drift was detected during routine verification for **`PAM Policy Drop-In: key (pam)`**. A full configuration file is already staged at **`/etc/pam.d/custom-key`**.

**Requirements:**
- Inspect the existing configuration in `/etc/pam.d/custom-key` and remediate the misconfigured/drifted setting so that it enforces **`service: key`**.
- Preserve the rest of the existing file structure and verify the change before grading.
