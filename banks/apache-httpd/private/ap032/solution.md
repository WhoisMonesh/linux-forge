```bash
grep -n 'ServerName legacy-ap032.invalid' /etc/apache2/sites-available/forum.conf
sed -i 's|ServerName legacy-ap032.invalid|ServerName forum.corp.internal|g' /etc/apache2/sites-available/forum.conf
ln -sfn /etc/apache2/sites-available/forum.conf /etc/apache2/sites-enabled/forum.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/forum.conf` contained a drifted/misconfigured value (`ServerName legacy-ap032.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
