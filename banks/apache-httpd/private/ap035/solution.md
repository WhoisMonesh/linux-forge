```bash
grep -n 'ServerName legacy-ap035.invalid' /etc/apache2/sites-available/geo.conf
sed -i 's|ServerName legacy-ap035.invalid|ServerName geo.corp.internal|g' /etc/apache2/sites-available/geo.conf
ln -sfn /etc/apache2/sites-available/geo.conf /etc/apache2/sites-enabled/geo.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/geo.conf` contained a drifted/misconfigured value (`ServerName legacy-ap035.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
