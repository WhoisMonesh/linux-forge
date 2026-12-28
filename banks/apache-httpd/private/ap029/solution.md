```bash
grep -n 'ServerName legacy-ap029.invalid' /etc/apache2/sites-available/finance.conf
sed -i 's|ServerName legacy-ap029.invalid|ServerName finance.corp.internal|g' /etc/apache2/sites-available/finance.conf
ln -sfn /etc/apache2/sites-available/finance.conf /etc/apache2/sites-enabled/finance.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/finance.conf` contained a drifted/misconfigured value (`ServerName legacy-ap029.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
