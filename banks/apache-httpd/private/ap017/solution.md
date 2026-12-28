```bash
grep -n 'ServerName legacy-ap017.invalid' /etc/apache2/sites-available/config.conf
sed -i 's|ServerName legacy-ap017.invalid|ServerName config.corp.internal|g' /etc/apache2/sites-available/config.conf
ln -sfn /etc/apache2/sites-available/config.conf /etc/apache2/sites-enabled/config.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/config.conf` contained a drifted/misconfigured value (`ServerName legacy-ap017.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
