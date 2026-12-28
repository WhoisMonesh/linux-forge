```bash
grep -n 'ServerName legacy-ap014.invalid' /etc/apache2/sites-available/chat.conf
sed -i 's|ServerName legacy-ap014.invalid|ServerName chat.corp.internal|g' /etc/apache2/sites-available/chat.conf
ln -sfn /etc/apache2/sites-available/chat.conf /etc/apache2/sites-enabled/chat.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/chat.conf` contained a drifted/misconfigured value (`ServerName legacy-ap014.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
