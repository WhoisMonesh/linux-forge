```bash
grep -n 'ServerName legacy-ap050.invalid' /etc/apache2/sites-available/loyalty.conf
sed -i 's|ServerName legacy-ap050.invalid|ServerName loyalty.corp.internal|g' /etc/apache2/sites-available/loyalty.conf
ln -sfn /etc/apache2/sites-available/loyalty.conf /etc/apache2/sites-enabled/loyalty.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/loyalty.conf` contained a drifted/misconfigured value (`ServerName legacy-ap050.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
