```bash
grep -n 'BROKEN_DIRECTIVE on' /etc/apache2/sites-enabled/fixsyn-crm.conf
sed -i 's|BROKEN_DIRECTIVE on|ServerSignature Off|g' /etc/apache2/sites-enabled/fixsyn-crm.conf
cat /etc/apache2/sites-enabled/fixsyn-crm.conf
```

**Root cause & fix:** Replacing `BROKEN_DIRECTIVE on` with `ServerSignature Off` restores valid configuration (`ServerSignature Off`) without duplicating keys or corrupting the file.
