```bash
grep -n 'ServerName legacy-ap026.invalid' /etc/apache2/sites-available/export.conf
sed -i 's|ServerName legacy-ap026.invalid|ServerName export.corp.internal|g' /etc/apache2/sites-available/export.conf
ln -sfn /etc/apache2/sites-available/export.conf /etc/apache2/sites-enabled/export.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/export.conf` contained a drifted/misconfigured value (`ServerName legacy-ap026.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
