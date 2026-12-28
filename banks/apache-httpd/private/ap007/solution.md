```bash
grep -n 'ServerName legacy-ap007.invalid' /etc/apache2/sites-available/auth.conf
sed -i 's|ServerName legacy-ap007.invalid|ServerName auth.corp.internal|g' /etc/apache2/sites-available/auth.conf
ln -sfn /etc/apache2/sites-available/auth.conf /etc/apache2/sites-enabled/auth.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/auth.conf` contained a drifted/misconfigured value (`ServerName legacy-ap007.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
