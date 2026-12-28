```bash
grep -n 'ServerName legacy-ap055.invalid' /etc/apache2/sites-available/metrics.conf
sed -i 's|ServerName legacy-ap055.invalid|ServerName metrics.corp.internal|g' /etc/apache2/sites-available/metrics.conf
ln -sfn /etc/apache2/sites-available/metrics.conf /etc/apache2/sites-enabled/metrics.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/metrics.conf` contained a drifted/misconfigured value (`ServerName legacy-ap055.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
