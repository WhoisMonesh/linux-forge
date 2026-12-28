```bash
grep -n 'ServerName legacy-ap040.invalid' /etc/apache2/sites-available/identity.conf
sed -i 's|ServerName legacy-ap040.invalid|ServerName identity.corp.internal|g' /etc/apache2/sites-available/identity.conf
ln -sfn /etc/apache2/sites-available/identity.conf /etc/apache2/sites-enabled/identity.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/identity.conf` contained a drifted/misconfigured value (`ServerName legacy-ap040.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
