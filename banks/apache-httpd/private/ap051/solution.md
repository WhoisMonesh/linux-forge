```bash
grep -n 'ServerName legacy-ap051.invalid' /etc/apache2/sites-available/mail.conf
sed -i 's|ServerName legacy-ap051.invalid|ServerName mail.corp.internal|g' /etc/apache2/sites-available/mail.conf
ln -sfn /etc/apache2/sites-available/mail.conf /etc/apache2/sites-enabled/mail.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/mail.conf` contained a drifted/misconfigured value (`ServerName legacy-ap051.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
