```bash
sed -i 's|BROKEN_DIRECTIVE on|ServerSignature Off|g' /etc/apache2/sites-enabled/fixsyn-helpdesk.conf
cat /etc/apache2/sites-enabled/fixsyn-helpdesk.conf
```

**Why:** Replacing `BROKEN_DIRECTIVE on` with `ServerSignature Off` restores valid configuration (`ServerSignature Off`) without duplicating keys or corrupting the file.
