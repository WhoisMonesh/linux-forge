```bash
grep -n 'ServerName legacy-ap003.invalid' /etc/apache2/sites-available/analytics.conf
sed -i 's|ServerName legacy-ap003.invalid|ServerName analytics.corp.internal|g' /etc/apache2/sites-available/analytics.conf
ln -sfn /etc/apache2/sites-available/analytics.conf /etc/apache2/sites-enabled/analytics.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/analytics.conf` contained a drifted/misconfigured value (`ServerName legacy-ap003.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
