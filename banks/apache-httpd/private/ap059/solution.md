```bash
grep -n 'ServerName legacy-ap059.invalid' /etc/apache2/sites-available/orders.conf
sed -i 's|ServerName legacy-ap059.invalid|ServerName orders.corp.internal|g' /etc/apache2/sites-available/orders.conf
ln -sfn /etc/apache2/sites-available/orders.conf /etc/apache2/sites-enabled/orders.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/orders.conf` contained a drifted/misconfigured value (`ServerName legacy-ap059.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
