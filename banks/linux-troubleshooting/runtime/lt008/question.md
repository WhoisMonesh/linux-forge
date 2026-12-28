# Fix SSH Root Login Enabled (auto)

Host audit / runtime health check flagged an incident related to **`/etc/ssh/sshd_config.d/fix-auto.conf`**.

**Tasks:**
1. Inspect `/etc/ssh/sshd_config.d/fix-auto.conf` and identify the non-compliant or broken parameter.
2. Update the file cleanly so it enforces **`PermitRootLogin no`**.
3. Preserve the surrounding configuration and confirm the fix with `cat /etc/ssh/sshd_config.d/fix-auto.conf`.
