```bash
grep -n 'ServerName legacy-ap008.invalid' /etc/apache2/sites-available/billing.conf
sed -i 's|ServerName legacy-ap008.invalid|ServerName billing.corp.internal|g' /etc/apache2/sites-available/billing.conf
ln -sfn /etc/apache2/sites-available/billing.conf /etc/apache2/sites-enabled/billing.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/billing.conf` contained a drifted/misconfigured value (`ServerName legacy-ap008.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
