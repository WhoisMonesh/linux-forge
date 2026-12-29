```bash
grep -n 'SSLProtocol TLSv1 SSLv3' /etc/apache2/sites-available/downloads-ssl.conf
sed -i 's|SSLProtocol TLSv1 SSLv3|SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1|g' /etc/apache2/sites-available/downloads-ssl.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/downloads-ssl.conf` contained a drifted/misconfigured value (`SSLProtocol TLSv1 SSLv3`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
