```bash
grep -n 'ServerName legacy-ap042.invalid' /etc/apache2/sites-available/ingest.conf
sed -i 's|ServerName legacy-ap042.invalid|ServerName ingest.corp.internal|g' /etc/apache2/sites-available/ingest.conf
ln -sfn /etc/apache2/sites-available/ingest.conf /etc/apache2/sites-enabled/ingest.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/ingest.conf` contained a drifted/misconfigured value (`ServerName legacy-ap042.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
