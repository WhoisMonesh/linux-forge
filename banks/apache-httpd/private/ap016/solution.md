```bash
grep -n 'ServerName legacy-ap016.invalid' /etc/apache2/sites-available/cms.conf
sed -i 's|ServerName legacy-ap016.invalid|ServerName cms.corp.internal|g' /etc/apache2/sites-available/cms.conf
ln -sfn /etc/apache2/sites-available/cms.conf /etc/apache2/sites-enabled/cms.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/cms.conf` contained a drifted/misconfigured value (`ServerName legacy-ap016.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
