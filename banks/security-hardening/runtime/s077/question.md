# Audit Rule: Watch /etc/shadow

Compliance scan reported a policy violation on **`Audit Rule: Watch /etc/shadow`**. A full configuration file is already staged at **`/etc/audit/rules.d/shadow.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/shadow.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/shadow -p wa -k shadow`**.
- Preserve the rest of the existing file structure and verify the change before grading.
