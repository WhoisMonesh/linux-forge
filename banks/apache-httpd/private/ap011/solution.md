```bash
grep -n 'ServerName legacy-ap011.invalid' /etc/apache2/sites-available/cart.conf
sed -i 's|ServerName legacy-ap011.invalid|ServerName cart.corp.internal|g' /etc/apache2/sites-available/cart.conf
ln -sfn /etc/apache2/sites-available/cart.conf /etc/apache2/sites-enabled/cart.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/cart.conf` contained a drifted/misconfigured value (`ServerName legacy-ap011.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
