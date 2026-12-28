# Disable SSH TCP Forwarding

Compliance scan reported a policy violation on **`Disable SSH TCP Forwarding`**. A full configuration file is already staged at **`/etc/ssh/sshd_config.d/03-tcpfwd.conf`**.

**Requirements:**
- Inspect the existing configuration in `/etc/ssh/sshd_config.d/03-tcpfwd.conf` and remediate the misconfigured/drifted setting so that it enforces **`AllowTcpForwarding no`**.
- Preserve the rest of the existing file structure and verify the change before grading.
