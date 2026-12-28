# Apache Rewrite HTTP to HTTPS for ledger

Traffic monitoring reported degraded or misrouted responses for **`Apache Rewrite HTTP to HTTPS for ledger`**. A full configuration file is already staged at **`/etc/apache2/conf-available/rewrite-ledger.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/rewrite-ledger.conf` and remediate the misconfigured/drifted setting so that it enforces **`https://ledger.corp.internal/`**.
- Preserve the rest of the existing file structure and verify the change before grading.
