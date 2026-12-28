# Fix SSH Root Login Enabled (mail)

Host audit / runtime health check flagged an incident related to **`/etc/ssh/sshd_config.d/fix-mail.conf`**.

**Tasks:**
1. Inspect `/etc/ssh/sshd_config.d/fix-mail.conf` and identify the non-compliant or broken parameter.
2. Update the file cleanly so it enforces **`PermitRootLogin no`**.
3. Preserve the surrounding configuration and confirm the fix with `cat /etc/ssh/sshd_config.d/fix-mail.conf`.
