# Disable SSH Agent Forwarding

Compliance scan reported a policy violation on **`Disable SSH Agent Forwarding`**. A full configuration file is already staged at **`/etc/ssh/sshd_config.d/04-agentfwd.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/ssh/sshd_config.d/04-agentfwd.conf` and remediate the misconfigured/drifted setting so that it enforces **`AllowAgentForwarding no`**.
- Preserve the rest of the existing file structure and verify the change before grading.
