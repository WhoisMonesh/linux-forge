```bash
grep -n 'ServerName legacy-ap002.invalid' /etc/apache2/sites-available/admin.conf
sed -i 's|ServerName legacy-ap002.invalid|ServerName admin.corp.internal|g' /etc/apache2/sites-available/admin.conf
ln -sfn /etc/apache2/sites-available/admin.conf /etc/apache2/sites-enabled/admin.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/admin.conf` contained a drifted/misconfigured value (`ServerName legacy-ap002.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
