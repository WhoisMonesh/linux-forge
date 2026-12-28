```bash
grep -n 'ServerName legacy-ap006.invalid' /etc/apache2/sites-available/audit.conf
sed -i 's|ServerName legacy-ap006.invalid|ServerName audit.corp.internal|g' /etc/apache2/sites-available/audit.conf
ln -sfn /etc/apache2/sites-available/audit.conf /etc/apache2/sites-enabled/audit.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/audit.conf` contained a drifted/misconfigured value (`ServerName legacy-ap006.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
