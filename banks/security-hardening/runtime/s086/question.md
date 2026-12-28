# Audit Rule: Watch /etc/selinux

Compliance scan reported a policy violation on **`Audit Rule: Watch /etc/selinux`**. A full configuration file is already staged at **`/etc/audit/rules.d/selinux.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/selinux.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/selinux/ -p wa -k mac`**.
- Preserve the rest of the existing file structure and verify the change before grading.
