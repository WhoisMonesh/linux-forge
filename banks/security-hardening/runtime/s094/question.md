# CIS Password Complexity Policy

Compliance scan reported a policy violation on **`CIS Password Complexity Policy`**. A full configuration file is already staged at **`/etc/security/pwquality.d/cis.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/security/pwquality.d/cis.conf` and remediate the misconfigured/drifted setting so that it enforces **`minlen = 14`**.
- Preserve the rest of the existing file structure and verify the change before grading.
