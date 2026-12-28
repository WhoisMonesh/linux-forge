# PAM Policy Drop-In: boot (pam)

Configuration drift was detected during routine verification for **`PAM Policy Drop-In: boot (pam)`**. A full configuration file is already staged at **`/etc/pam.d/custom-boot`**.

**Requirements:**
- Inspect the existing configuration in `/etc/pam.d/custom-boot` and remediate the misconfigured/drifted setting so that it enforces **`service: boot`**.
- Preserve the rest of the existing file structure and verify the change before grading.
