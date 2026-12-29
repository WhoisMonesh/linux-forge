```bash
sed -i 's|PermitRootLogin yes|PermitRootLogin no|g' /etc/ssh/sshd_config.d/99-hardening.conf
sed -i 's|PasswordAuthentication yes|PasswordAuthentication no|g' /etc/ssh/sshd_config.d/99-hardening.conf
chmod 0440 /etc/sudoers.d/ops-ci
ufw allow 22/tcp && ufw enable
```

**Root cause & fix:** Root and password SSH logins were enabled, the sudoers drop-in was world-writable (`0666`), and UFW was disabled.
