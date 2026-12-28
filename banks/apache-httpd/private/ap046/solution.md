```bash
grep -n 'ServerName legacy-ap046.invalid' /etc/apache2/sites-available/kiosk.conf
sed -i 's|ServerName legacy-ap046.invalid|ServerName kiosk.corp.internal|g' /etc/apache2/sites-available/kiosk.conf
ln -sfn /etc/apache2/sites-available/kiosk.conf /etc/apache2/sites-enabled/kiosk.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/kiosk.conf` contained a drifted/misconfigured value (`ServerName legacy-ap046.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
