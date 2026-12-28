```bash
grep -n 'invalid_opt' /etc/fstab.d/fix-crm.conf
sed -i 's|invalid_opt|defaults,nofail|g' /etc/fstab.d/fix-crm.conf
cat /etc/fstab.d/fix-crm.conf
```

**Root cause & fix:** Replacing `invalid_opt` with `defaults,nofail` restores valid configuration (`defaults,nofail`) without duplicating keys or corrupting the file.
