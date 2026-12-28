# Audit Rule: Watch /etc/sysctl.conf

Compliance scan reported a policy violation on **`Audit Rule: Watch /etc/sysctl.conf`**. A full configuration file is already staged at **`/etc/audit/rules.d/sysctl.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/sysctl.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/sysctl.conf -p wa -k sysctl`**.
- Preserve the rest of the existing file structure and verify the change before grading.
