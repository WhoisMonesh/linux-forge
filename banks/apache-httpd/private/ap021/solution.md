```bash
grep -n 'ServerName legacy-ap021.invalid' /etc/apache2/sites-available/docs.conf
sed -i 's|ServerName legacy-ap021.invalid|ServerName docs.corp.internal|g' /etc/apache2/sites-available/docs.conf
ln -sfn /etc/apache2/sites-available/docs.conf /etc/apache2/sites-enabled/docs.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/docs.conf` contained a drifted/misconfigured value (`ServerName legacy-ap021.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
