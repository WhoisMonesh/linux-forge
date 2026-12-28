```bash
grep -n 'ServerName legacy-ap010.invalid' /etc/apache2/sites-available/booking.conf
sed -i 's|ServerName legacy-ap010.invalid|ServerName booking.corp.internal|g' /etc/apache2/sites-available/booking.conf
ln -sfn /etc/apache2/sites-available/booking.conf /etc/apache2/sites-enabled/booking.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/booking.conf` contained a drifted/misconfigured value (`ServerName legacy-ap010.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
