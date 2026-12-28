# Weekday Ops Digest Cron

Configuration drift was detected during routine verification for **`Weekday Ops Digest Cron`**. A full configuration file is already staged at **`/etc/cron.d/standup-digest`**.

**Requirements:**
- Inspect the existing configuration in `/etc/cron.d/standup-digest` and remediate the misconfigured/drifted setting so that it enforces **`0 6 * * 1-5 root /usr/local/bin/standup-digest.sh`**.
- Preserve the rest of the existing file structure and verify the change before grading.
