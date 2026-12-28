```bash
grep -n 'ServerName legacy-ap041.invalid' /etc/apache2/sites-available/images.conf
sed -i 's|ServerName legacy-ap041.invalid|ServerName images.corp.internal|g' /etc/apache2/sites-available/images.conf
ln -sfn /etc/apache2/sites-available/images.conf /etc/apache2/sites-enabled/images.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/images.conf` contained a drifted/misconfigured value (`ServerName legacy-ap041.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
