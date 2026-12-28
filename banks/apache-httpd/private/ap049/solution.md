```bash
grep -n 'ServerName legacy-ap049.invalid' /etc/apache2/sites-available/links.conf
sed -i 's|ServerName legacy-ap049.invalid|ServerName links.corp.internal|g' /etc/apache2/sites-available/links.conf
ln -sfn /etc/apache2/sites-available/links.conf /etc/apache2/sites-enabled/links.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/links.conf` contained a drifted/misconfigured value (`ServerName legacy-ap049.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
