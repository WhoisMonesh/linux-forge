```bash
grep -n 'ServerName legacy-ap013.invalid' /etc/apache2/sites-available/cdn.conf
sed -i 's|ServerName legacy-ap013.invalid|ServerName cdn.corp.internal|g' /etc/apache2/sites-available/cdn.conf
ln -sfn /etc/apache2/sites-available/cdn.conf /etc/apache2/sites-enabled/cdn.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/cdn.conf` contained a drifted/misconfigured value (`ServerName legacy-ap013.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
