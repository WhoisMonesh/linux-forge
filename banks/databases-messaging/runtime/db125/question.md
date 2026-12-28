# Redis Hardening: events (redis)

Configuration drift was detected during routine verification for **`Redis Hardening: events (redis)`**. A full configuration file is already staged at **`/etc/redis/conf.d/events.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/redis/conf.d/events.conf` and remediate the misconfigured/drifted setting so that it enforces **`bind 127.0.0.1`**.
- Preserve the rest of the existing file structure and verify the change before grading.
