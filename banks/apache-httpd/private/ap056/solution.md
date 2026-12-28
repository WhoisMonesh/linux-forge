```bash
grep -n 'ServerName legacy-ap056.invalid' /etc/apache2/sites-available/mobile.conf
sed -i 's|ServerName legacy-ap056.invalid|ServerName mobile.corp.internal|g' /etc/apache2/sites-available/mobile.conf
ln -sfn /etc/apache2/sites-available/mobile.conf /etc/apache2/sites-enabled/mobile.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/mobile.conf` contained a drifted/misconfigured value (`ServerName legacy-ap056.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
