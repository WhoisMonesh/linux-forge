# Audit Rule: Watch /etc/sudoers

Security audit flagged a non-compliant privilege policy in `/etc/audit/rules.d/sudoers.rules`. A full configuration file is already staged at **`/etc/audit/rules.d/sudoers.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/sudoers.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/sudoers -p wa -k scope`**.
- Preserve the rest of the existing file structure and verify the change before grading.
