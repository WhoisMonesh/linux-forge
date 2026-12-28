```bash
grep -n 'ServerName legacy-ap023.invalid' /etc/apache2/sites-available/email.conf
sed -i 's|ServerName legacy-ap023.invalid|ServerName email.corp.internal|g' /etc/apache2/sites-available/email.conf
ln -sfn /etc/apache2/sites-available/email.conf /etc/apache2/sites-enabled/email.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/email.conf` contained a drifted/misconfigured value (`ServerName legacy-ap023.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
