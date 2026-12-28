```bash
grep -n 'PermitRootLogin yes' /etc/ssh/sshd_config.d/fix-chat.conf
sed -i 's|PermitRootLogin yes|PermitRootLogin no|g' /etc/ssh/sshd_config.d/fix-chat.conf
cat /etc/ssh/sshd_config.d/fix-chat.conf
```

**Root cause & fix:** Replacing `PermitRootLogin yes` with `PermitRootLogin no` restores valid configuration (`PermitRootLogin no`) without duplicating keys or corrupting the file.
