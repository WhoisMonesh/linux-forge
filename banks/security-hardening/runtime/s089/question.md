# Audit Rule: Watch systemd units

Compliance scan reported a policy violation on **`Audit Rule: Watch systemd units`**. A full configuration file is already staged at **`/etc/audit/rules.d/systemd.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/systemd.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/systemd/system/ -p wa -k units`**.
- Preserve the rest of the existing file structure and verify the change before grading.
