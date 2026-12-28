```bash
grep -n 'ServerName legacy-ap052.invalid' /etc/apache2/sites-available/maps.conf
sed -i 's|ServerName legacy-ap052.invalid|ServerName maps.corp.internal|g' /etc/apache2/sites-available/maps.conf
ln -sfn /etc/apache2/sites-available/maps.conf /etc/apache2/sites-enabled/maps.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/maps.conf` contained a drifted/misconfigured value (`ServerName legacy-ap052.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
