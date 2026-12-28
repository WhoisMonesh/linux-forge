# Audit Rule: Watch sshd_config

Compliance scan reported a policy violation on **`Audit Rule: Watch sshd_config`**. A full configuration file is already staged at **`/etc/audit/rules.d/sshd.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/sshd.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/ssh/sshd_config -p wa -k sshd`**.
- Preserve the rest of the existing file structure and verify the change before grading.
