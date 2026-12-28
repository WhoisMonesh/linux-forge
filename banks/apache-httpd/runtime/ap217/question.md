# Apache Rewrite HTTP to HTTPS for grpc

Traffic monitoring reported degraded or misrouted responses for **`Apache Rewrite HTTP to HTTPS for grpc`**. A full configuration file is already staged at **`/etc/apache2/conf-available/rewrite-grpc.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/rewrite-grpc.conf` and remediate the misconfigured/drifted setting so that it enforces **`https://grpc.corp.internal/`**.
- Preserve the rest of the existing file structure and verify the change before grading.
