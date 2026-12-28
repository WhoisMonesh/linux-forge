# PostgreSQL Tuning: audit (postgres)

Compliance scan reported a policy violation on **`PostgreSQL Tuning: audit (postgres)`**. A full configuration file is already staged at **`/etc/postgresql/16/main/conf.d/audit.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/postgresql/16/main/conf.d/audit.conf` and remediate the misconfigured/drifted setting so that it enforces **`max_connections = 200`**.
- Preserve the rest of the existing file structure and verify the change before grading.
