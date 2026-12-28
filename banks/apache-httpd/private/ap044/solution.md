```bash
grep -n 'ServerName legacy-ap044.invalid' /etc/apache2/sites-available/invoice.conf
sed -i 's|ServerName legacy-ap044.invalid|ServerName invoice.corp.internal|g' /etc/apache2/sites-available/invoice.conf
ln -sfn /etc/apache2/sites-available/invoice.conf /etc/apache2/sites-enabled/invoice.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/invoice.conf` contained a drifted/misconfigured value (`ServerName legacy-ap044.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
