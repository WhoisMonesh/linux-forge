```bash
grep -n 'ServerName legacy-ap028.invalid' /etc/apache2/sites-available/files.conf
sed -i 's|ServerName legacy-ap028.invalid|ServerName files.corp.internal|g' /etc/apache2/sites-available/files.conf
ln -sfn /etc/apache2/sites-available/files.conf /etc/apache2/sites-enabled/files.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/files.conf` contained a drifted/misconfigured value (`ServerName legacy-ap028.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
