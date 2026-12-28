```bash
grep -n 'ServerName legacy-ap037.invalid' /etc/apache2/sites-available/grpc.conf
sed -i 's|ServerName legacy-ap037.invalid|ServerName grpc.corp.internal|g' /etc/apache2/sites-available/grpc.conf
ln -sfn /etc/apache2/sites-available/grpc.conf /etc/apache2/sites-enabled/grpc.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/grpc.conf` contained a drifted/misconfigured value (`ServerName legacy-ap037.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
