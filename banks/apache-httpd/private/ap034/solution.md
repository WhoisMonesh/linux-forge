```bash
grep -n 'ServerName legacy-ap034.invalid' /etc/apache2/sites-available/gateway.conf
sed -i 's|ServerName legacy-ap034.invalid|ServerName gateway.corp.internal|g' /etc/apache2/sites-available/gateway.conf
ln -sfn /etc/apache2/sites-available/gateway.conf /etc/apache2/sites-enabled/gateway.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/gateway.conf` contained a drifted/misconfigured value (`ServerName legacy-ap034.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
