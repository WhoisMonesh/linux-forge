```bash
grep -n 'ServerName legacy-ap047.invalid' /etc/apache2/sites-available/ledger.conf
sed -i 's|ServerName legacy-ap047.invalid|ServerName ledger.corp.internal|g' /etc/apache2/sites-available/ledger.conf
ln -sfn /etc/apache2/sites-available/ledger.conf /etc/apache2/sites-enabled/ledger.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/ledger.conf` contained a drifted/misconfigured value (`ServerName legacy-ap047.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
