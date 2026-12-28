# PAM Policy Drop-In: ha (pam)

Configuration drift was detected during routine verification for **`PAM Policy Drop-In: ha (pam)`**. A full configuration file is already staged at **`/etc/pam.d/custom-ha`**.

**Requirements:**
- Inspect the existing configuration in `/etc/pam.d/custom-ha` and remediate the misconfigured/drifted setting so that it enforces **`service: ha`**.
- Preserve the rest of the existing file structure and verify the change before grading.
