```bash
grep -n 'ServerName legacy-ap015.invalid' /etc/apache2/sites-available/checkout.conf
sed -i 's|ServerName legacy-ap015.invalid|ServerName checkout.corp.internal|g' /etc/apache2/sites-available/checkout.conf
ln -sfn /etc/apache2/sites-available/checkout.conf /etc/apache2/sites-enabled/checkout.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/checkout.conf` contained a drifted/misconfigured value (`ServerName legacy-ap015.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
