# Audit Rule: Watch /etc/hosts

Compliance scan reported a policy violation on **`Audit Rule: Watch /etc/hosts`**. A full configuration file is already staged at **`/etc/audit/rules.d/hosts.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/hosts.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/hosts -p wa -k network`**.
- Preserve the rest of the existing file structure and verify the change before grading.
