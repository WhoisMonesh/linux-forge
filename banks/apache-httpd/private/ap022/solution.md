```bash
grep -n 'ServerName legacy-ap022.invalid' /etc/apache2/sites-available/downloads.conf
sed -i 's|ServerName legacy-ap022.invalid|ServerName downloads.corp.internal|g' /etc/apache2/sites-available/downloads.conf
ln -sfn /etc/apache2/sites-available/downloads.conf /etc/apache2/sites-enabled/downloads.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/downloads.conf` contained a drifted/misconfigured value (`ServerName legacy-ap022.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
