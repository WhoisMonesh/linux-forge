```bash
grep -n 'ServerName legacy-ap045.invalid' /etc/apache2/sites-available/jobs.conf
sed -i 's|ServerName legacy-ap045.invalid|ServerName jobs.corp.internal|g' /etc/apache2/sites-available/jobs.conf
ln -sfn /etc/apache2/sites-available/jobs.conf /etc/apache2/sites-enabled/jobs.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/jobs.conf` contained a drifted/misconfigured value (`ServerName legacy-ap045.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
