```bash
grep -n 'ServerName legacy-ap005.invalid' /etc/apache2/sites-available/assets.conf
sed -i 's|ServerName legacy-ap005.invalid|ServerName assets.corp.internal|g' /etc/apache2/sites-available/assets.conf
ln -sfn /etc/apache2/sites-available/assets.conf /etc/apache2/sites-enabled/assets.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/assets.conf` contained a drifted/misconfigured value (`ServerName legacy-ap005.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
