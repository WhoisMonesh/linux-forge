# Nightly PostgreSQL Dump Cron

Configuration drift was detected during routine verification for **`Nightly PostgreSQL Dump Cron`**. A full configuration file is already staged at **`/etc/cron.d/db-dump`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/db-dump` and remediate the misconfigured/drifted setting so that it enforces **`0 1 * * * root /usr/local/bin/db-dump.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
