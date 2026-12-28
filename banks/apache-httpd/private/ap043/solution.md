```bash
grep -n 'ServerName legacy-ap043.invalid' /etc/apache2/sites-available/inventory.conf
sed -i 's|ServerName legacy-ap043.invalid|ServerName inventory.corp.internal|g' /etc/apache2/sites-available/inventory.conf
ln -sfn /etc/apache2/sites-available/inventory.conf /etc/apache2/sites-enabled/inventory.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/inventory.conf` contained a drifted/misconfigured value (`ServerName legacy-ap043.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
