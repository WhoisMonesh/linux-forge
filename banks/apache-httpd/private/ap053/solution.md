```bash
grep -n 'ServerName legacy-ap053.invalid' /etc/apache2/sites-available/media.conf
sed -i 's|ServerName legacy-ap053.invalid|ServerName media.corp.internal|g' /etc/apache2/sites-available/media.conf
ln -sfn /etc/apache2/sites-available/media.conf /etc/apache2/sites-enabled/media.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/media.conf` contained a drifted/misconfigured value (`ServerName legacy-ap053.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
