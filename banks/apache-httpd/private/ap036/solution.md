```bash
grep -n 'ServerName legacy-ap036.invalid' /etc/apache2/sites-available/graphql.conf
sed -i 's|ServerName legacy-ap036.invalid|ServerName graphql.corp.internal|g' /etc/apache2/sites-available/graphql.conf
ln -sfn /etc/apache2/sites-available/graphql.conf /etc/apache2/sites-enabled/graphql.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/graphql.conf` contained a drifted/misconfigured value (`ServerName legacy-ap036.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
