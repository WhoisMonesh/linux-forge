```bash
grep -n 'ServerName legacy-ap030.invalid' /etc/apache2/sites-available/flags.conf
sed -i 's|ServerName legacy-ap030.invalid|ServerName flags.corp.internal|g' /etc/apache2/sites-available/flags.conf
ln -sfn /etc/apache2/sites-available/flags.conf /etc/apache2/sites-enabled/flags.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/flags.conf` contained a drifted/misconfigured value (`ServerName legacy-ap030.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
