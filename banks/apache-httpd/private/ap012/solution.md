```bash
grep -n 'ServerName legacy-ap012.invalid' /etc/apache2/sites-available/catalog.conf
sed -i 's|ServerName legacy-ap012.invalid|ServerName catalog.corp.internal|g' /etc/apache2/sites-available/catalog.conf
ln -sfn /etc/apache2/sites-available/catalog.conf /etc/apache2/sites-enabled/catalog.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/catalog.conf` contained a drifted/misconfigured value (`ServerName legacy-ap012.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
