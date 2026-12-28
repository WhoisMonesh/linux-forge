# Nightly Redis Snapshot Cron

Configuration drift was detected during routine verification for **`Nightly Redis Snapshot Cron`**. A full configuration file is already staged at **`/etc/cron.d/redis-bgsave`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/redis-bgsave` and remediate the misconfigured/drifted setting so that it enforces **`0 2 * * * root /usr/local/bin/redis-bgsave.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
