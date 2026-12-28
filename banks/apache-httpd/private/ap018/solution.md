```bash
grep -n 'ServerName legacy-ap018.invalid' /etc/apache2/sites-available/crm.conf
sed -i 's|ServerName legacy-ap018.invalid|ServerName crm.corp.internal|g' /etc/apache2/sites-available/crm.conf
ln -sfn /etc/apache2/sites-available/crm.conf /etc/apache2/sites-enabled/crm.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/crm.conf` contained a drifted/misconfigured value (`ServerName legacy-ap018.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
