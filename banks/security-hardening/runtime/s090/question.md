# Audit Rule: Watch Kernel Module Loads

Compliance scan reported a policy violation on **`Audit Rule: Watch Kernel Module Loads`**. A full configuration file is already staged at **`/etc/audit/rules.d/modules.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/modules.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /sbin/insmod -p x -k modules`**.
- Preserve the rest of the existing file structure and verify the change before grading.
