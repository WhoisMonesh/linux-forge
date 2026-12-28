```bash
grep -n 'ServerName legacy-ap058.invalid' /etc/apache2/sites-available/oauth.conf
sed -i 's|ServerName legacy-ap058.invalid|ServerName oauth.corp.internal|g' /etc/apache2/sites-available/oauth.conf
ln -sfn /etc/apache2/sites-available/oauth.conf /etc/apache2/sites-enabled/oauth.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/oauth.conf` contained a drifted/misconfigured value (`ServerName legacy-ap058.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
