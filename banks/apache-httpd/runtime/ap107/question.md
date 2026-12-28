# Apache ProxyPass Reverse for ledger

Traffic monitoring reported degraded or misrouted responses for **`Apache ProxyPass Reverse for ledger`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-ledger.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-ledger.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9246/ledger`**.
- Preserve the rest of the existing file structure and verify the change before grading.
