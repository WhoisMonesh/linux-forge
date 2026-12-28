# PAM Policy Drop-In: hook (pam)

Configuration drift was detected during routine verification for **`PAM Policy Drop-In: hook (pam)`**. A full configuration file is already staged at **`/etc/pam.d/custom-hook`**.

**Requirements:**
- Inspect the existing configuration in `/etc/pam.d/custom-hook` and remediate the misconfigured/drifted setting so that it enforces **`service: hook`**.
- Preserve the rest of the existing file structure and verify the change before grading.
