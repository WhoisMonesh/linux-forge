# Audit Rule: Watch /etc/passwd

Compliance scan reported a policy violation on **`Audit Rule: Watch /etc/passwd`**. A full configuration file is already staged at **`/etc/audit/rules.d/identity.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/identity.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/passwd -p wa -k identity`**.
- Preserve the rest of the existing file structure and verify the change before grading.
