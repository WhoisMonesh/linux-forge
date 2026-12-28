```bash
grep -n 'invalid_opt' /etc/fstab.d/fix-log.conf
sed -i 's|invalid_opt|defaults,nofail|g' /etc/fstab.d/fix-log.conf
cat /etc/fstab.d/fix-log.conf
```

**Root cause & fix:** Replacing `invalid_opt` with `defaults,nofail` restores valid configuration (`defaults,nofail`) without duplicating keys or corrupting the file.
