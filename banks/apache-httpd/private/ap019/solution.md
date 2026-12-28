```bash
grep -n 'ServerName legacy-ap019.invalid' /etc/apache2/sites-available/dashboard.conf
sed -i 's|ServerName legacy-ap019.invalid|ServerName dashboard.corp.internal|g' /etc/apache2/sites-available/dashboard.conf
ln -sfn /etc/apache2/sites-available/dashboard.conf /etc/apache2/sites-enabled/dashboard.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/dashboard.conf` contained a drifted/misconfigured value (`ServerName legacy-ap019.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
