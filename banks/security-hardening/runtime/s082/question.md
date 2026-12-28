# Audit Rule: Watch /etc/crontab

Compliance scan reported a policy violation on **`Audit Rule: Watch /etc/crontab`**. A full configuration file is already staged at **`/etc/audit/rules.d/cron.rules`**.

**Requirements:**
- Inspect the existing configuration in `/etc/audit/rules.d/cron.rules` and remediate the misconfigured/drifted setting so that it enforces **`-w /etc/crontab -p wa -k cron`**.
- Preserve the rest of the existing file structure and verify the change before grading.
