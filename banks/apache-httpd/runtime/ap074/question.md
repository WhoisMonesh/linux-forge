# Apache ProxyPass Reverse for chat

Traffic monitoring reported degraded or misrouted responses for **`Apache ProxyPass Reverse for chat`**. A full configuration file is already staged at **`/etc/apache2/conf-available/proxy-chat.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/apache2/conf-available/proxy-chat.conf` and remediate the misconfigured/drifted setting so that it enforces **`127.0.0.1:9213/chat`**.
- Preserve the rest of the existing file structure and verify the change before grading.
