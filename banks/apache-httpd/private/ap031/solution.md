```bash
grep -n 'ServerName legacy-ap031.invalid' /etc/apache2/sites-available/forms.conf
sed -i 's|ServerName legacy-ap031.invalid|ServerName forms.corp.internal|g' /etc/apache2/sites-available/forms.conf
ln -sfn /etc/apache2/sites-available/forms.conf /etc/apache2/sites-enabled/forms.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/forms.conf` contained a drifted/misconfigured value (`ServerName legacy-ap031.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
