# Fix SSH Root Login Enabled (alert)

Host audit / runtime health check flagged an incident related to **`/etc/ssh/sshd_config.d/fix-alert.conf`**.

**Tasks:**
1. Inspect `/etc/ssh/sshd_config.d/fix-alert.conf` and identify the non-compliant or broken parameter.
2. Update the file cleanly so it enforces **`PermitRootLogin no`**.
3. Preserve the surrounding configuration and confirm the fix with `cat /etc/ssh/sshd_config.d/fix-alert.conf`.
