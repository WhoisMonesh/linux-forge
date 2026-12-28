```bash
grep -n 'ServerName legacy-ap025.invalid' /etc/apache2/sites-available/events.conf
sed -i 's|ServerName legacy-ap025.invalid|ServerName events.corp.internal|g' /etc/apache2/sites-available/events.conf
ln -sfn /etc/apache2/sites-available/events.conf /etc/apache2/sites-enabled/events.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/events.conf` contained a drifted/misconfigured value (`ServerName legacy-ap025.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
