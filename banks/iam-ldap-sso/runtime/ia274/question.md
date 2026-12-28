# PAM Policy Drop-In: cron (pam)

Configuration drift was detected during routine verification for **`PAM Policy Drop-In: cron (pam)`**. A full configuration file is already staged at **`/etc/pam.d/custom-cron`**.

**Requirements:**
- Inspect the existing configuration in `/etc/pam.d/custom-cron` and remediate the misconfigured/drifted setting so that it enforces **`service: cron`**.
- Preserve the rest of the existing file structure and verify the change before grading.
