```bash
grep -n 'ServerName legacy-ap024.invalid' /etc/apache2/sites-available/erp.conf
sed -i 's|ServerName legacy-ap024.invalid|ServerName erp.corp.internal|g' /etc/apache2/sites-available/erp.conf
ln -sfn /etc/apache2/sites-available/erp.conf /etc/apache2/sites-enabled/erp.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/erp.conf` contained a drifted/misconfigured value (`ServerName legacy-ap024.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
