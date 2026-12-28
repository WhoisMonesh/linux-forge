# Nightly Audit Export Cron

Compliance scan reported a policy violation on **`Nightly Audit Export Cron`**. A full configuration file is already staged at **`/etc/cron.d/audit-export`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/audit-export` and remediate the misconfigured/drifted setting so that it enforces **`30 2 * * * root /usr/local/bin/audit-export.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
