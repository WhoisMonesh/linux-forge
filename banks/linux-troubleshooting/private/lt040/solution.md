```bash
sed -i 's|PermitRootLogin yes|PermitRootLogin no|g' /etc/ssh/sshd_config.d/fix-form.conf
cat /etc/ssh/sshd_config.d/fix-form.conf
```

**Why:** Replacing `PermitRootLogin yes` with `PermitRootLogin no` restores valid configuration (`PermitRootLogin no`) without duplicating keys or corrupting the file.
