# Audit Rule: Watch /etc/apparmor.d

Compliance scan reported a policy violation on **`Audit Rule: Watch /etc/apparmor.d`**. A full configuration file is already staged at **`/etc/audit/rules.d/apparmor.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/apparmor.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/apparmor.d/ -p wa -k mac`**.
- Preserve the rest of the existing file structure and verify the change before grading.
