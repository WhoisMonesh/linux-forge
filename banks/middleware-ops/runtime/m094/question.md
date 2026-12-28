# Monthly Cold Log Archive Cron

Configuration drift was detected during routine verification for **`Monthly Cold Log Archive Cron`**. A full configuration file is already staged at **`/etc/cron.d/archive-logs`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/archive-logs` and remediate the misconfigured/drifted setting so that it enforces **`0 4 1 * * root /usr/local/bin/archive-logs.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
