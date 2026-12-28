```bash
grep -n 'ServerName legacy-ap004.invalid' /etc/apache2/sites-available/api.conf
sed -i 's|ServerName legacy-ap004.invalid|ServerName api.corp.internal|g' /etc/apache2/sites-available/api.conf
ln -sfn /etc/apache2/sites-available/api.conf /etc/apache2/sites-enabled/api.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/api.conf` contained a drifted/misconfigured value (`ServerName legacy-ap004.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
