# Audit Rule: Watch /etc/pam.d

Compliance scan reported a policy violation on **`Audit Rule: Watch /etc/pam.d`**. A full configuration file is already staged at **`/etc/audit/rules.d/pam.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/pam.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/pam.d/ -p wa -k pam`**.
- Preserve the rest of the existing file structure and verify the change before grading.
