# SSH Legal Warning Banner Config

Compliance scan reported a policy violation on **`SSH Legal Warning Banner Config`**. A full configuration file is already staged at **`/etc/ssh/sshd_config.d/01-banner.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/ssh/sshd_config.d/01-banner.conf` and remediate the misconfigured/drifted setting so that it enforces **`Banner /etc/issue.net`**.
- Preserve the rest of the existing file structure and verify the change before grading.
