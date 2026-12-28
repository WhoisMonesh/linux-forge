```bash
grep -n 'ServerName legacy-ap033.invalid' /etc/apache2/sites-available/fraud.conf
sed -i 's|ServerName legacy-ap033.invalid|ServerName fraud.corp.internal|g' /etc/apache2/sites-available/fraud.conf
ln -sfn /etc/apache2/sites-available/fraud.conf /etc/apache2/sites-enabled/fraud.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/fraud.conf` contained a drifted/misconfigured value (`ServerName legacy-ap033.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
