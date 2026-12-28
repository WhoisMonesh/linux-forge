# Apache ProxyPass Reverse for jobs

Traffic monitoring reported degraded or misrouted responses for **`Apache ProxyPass Reverse for jobs`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-jobs.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-jobs.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9244/jobs`**.
- Preserve the rest of the existing file structure and verify the change before grading.
