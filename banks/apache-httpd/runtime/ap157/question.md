# Apache SSL VirtualHost for grpc

Traffic monitoring reported degraded or misrouted responses for **`Apache SSL VirtualHost for grpc`**. A full configuration file is already staged at **`/etc/apache2/sites-available/grpc-ssl.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/sites-available/grpc-ssl.conf` and remediate the misconfigured/drifted setting so that it enforces **`SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1`**.
- Preserve the rest of the existing file structure and verify the change before grading.
