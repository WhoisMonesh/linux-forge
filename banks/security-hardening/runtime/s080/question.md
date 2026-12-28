# Audit Rule: Watch /etc/sudoers.d

Security audit flagged a non-compliant privilege policy in `/etc/audit/rules.d/sudoers-d.rules`. A full configuration file is already staged at **`/etc/audit/rules.d/sudoers-d.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/sudoers-d.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/sudoers.d/ -p wa -k scope`**.
- Preserve the rest of the existing file structure and verify the change before grading.
