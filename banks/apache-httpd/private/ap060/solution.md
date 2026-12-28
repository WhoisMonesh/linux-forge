```bash
grep -n 'ServerName legacy-ap060.invalid' /etc/apache2/sites-available/partner.conf
sed -i 's|ServerName legacy-ap060.invalid|ServerName partner.corp.internal|g' /etc/apache2/sites-available/partner.conf
ln -sfn /etc/apache2/sites-available/partner.conf /etc/apache2/sites-enabled/partner.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/partner.conf` contained a drifted/misconfigured value (`ServerName legacy-ap060.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
