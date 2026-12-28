```bash
grep -n 'ServerName legacy-ap020.invalid' /etc/apache2/sites-available/data.conf
sed -i 's|ServerName legacy-ap020.invalid|ServerName data.corp.internal|g' /etc/apache2/sites-available/data.conf
ln -sfn /etc/apache2/sites-available/data.conf /etc/apache2/sites-enabled/data.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/data.conf` contained a drifted/misconfigured value (`ServerName legacy-ap020.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
