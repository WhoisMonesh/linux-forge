```bash
grep -n 'LEGACY_DRIFT_AP138' /etc/apache2/sites-available/crm-ssl.conf
sed -i 's|LEGACY_DRIFT_AP138|SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1|g' /etc/apache2/sites-available/crm-ssl.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/sites-available/crm-ssl.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_AP138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
