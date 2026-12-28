```bash
grep -n 'LEGACY_DRIFT_AP154' /etc/apache2/sites-available/gateway-ssl.conf
sed -i 's|LEGACY_DRIFT_AP154|SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1|g' /etc/apache2/sites-available/gateway-ssl.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/gateway-ssl.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP154`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
