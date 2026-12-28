```bash
grep -n 'PermitRootLogin yes' /etc/ssh/sshd_config.d/fix-img.conf
sed -i 's|PermitRootLogin yes|PermitRootLogin no|g' /etc/ssh/sshd_config.d/fix-img.conf
cat /etc/ssh/sshd_config.d/fix-img.conf
```

**Root cause & fix:** Replacing `PermitRootLogin yes` with `PermitRootLogin no` restores valid configuration (`PermitRootLogin no`) without duplicating keys or corrupting the file.
