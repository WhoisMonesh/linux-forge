```bash
grep -n 'ServerName legacy-ap027.invalid' /etc/apache2/sites-available/feed.conf
sed -i 's|ServerName legacy-ap027.invalid|ServerName feed.corp.internal|g' /etc/apache2/sites-available/feed.conf
ln -sfn /etc/apache2/sites-available/feed.conf /etc/apache2/sites-enabled/feed.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/feed.conf` contained a drifted/misconfigured value (`ServerName legacy-ap027.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
