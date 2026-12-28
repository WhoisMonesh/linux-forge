```bash
grep -n 'ServerName legacy-ap001.invalid' /etc/apache2/sites-available/accounts.conf
sed -i 's|ServerName legacy-ap001.invalid|ServerName accounts.corp.internal|g' /etc/apache2/sites-available/accounts.conf
ln -sfn /etc/apache2/sites-available/accounts.conf /etc/apache2/sites-enabled/accounts.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/accounts.conf` contained a drifted/misconfigured value (`ServerName legacy-ap001.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
