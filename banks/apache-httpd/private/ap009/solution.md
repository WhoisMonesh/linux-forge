```bash
grep -n 'ServerName legacy-ap009.invalid' /etc/apache2/sites-available/blog.conf
sed -i 's|ServerName legacy-ap009.invalid|ServerName blog.corp.internal|g' /etc/apache2/sites-available/blog.conf
ln -sfn /etc/apache2/sites-available/blog.conf /etc/apache2/sites-enabled/blog.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/blog.conf` contained a drifted/misconfigured value (`ServerName legacy-ap009.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
