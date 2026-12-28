```bash
grep -n 'ServerName legacy-ap054.invalid' /etc/apache2/sites-available/members.conf
sed -i 's|ServerName legacy-ap054.invalid|ServerName members.corp.internal|g' /etc/apache2/sites-available/members.conf
ln -sfn /etc/apache2/sites-available/members.conf /etc/apache2/sites-enabled/members.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/members.conf` contained a drifted/misconfigured value (`ServerName legacy-ap054.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
