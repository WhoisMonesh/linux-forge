```bash
grep -n 'ServerName legacy-ap038.invalid' /etc/apache2/sites-available/helpdesk.conf
sed -i 's|ServerName legacy-ap038.invalid|ServerName helpdesk.corp.internal|g' /etc/apache2/sites-available/helpdesk.conf
ln -sfn /etc/apache2/sites-available/helpdesk.conf /etc/apache2/sites-enabled/helpdesk.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/helpdesk.conf` contained a drifted/misconfigured value (`ServerName legacy-ap038.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
