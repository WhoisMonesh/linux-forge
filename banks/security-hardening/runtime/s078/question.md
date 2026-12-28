# Audit Rule: Watch /etc/group

Compliance scan reported a policy violation on **`Audit Rule: Watch /etc/group`**. A full configuration file is already staged at **`/etc/audit/rules.d/group.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/group.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/group -p wa -k group`**.
- Preserve the rest of the existing file structure and verify the change before grading.
