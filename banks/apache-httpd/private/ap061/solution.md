```bash
grep -n 'STALE_ADDR_AP061' /etc/apache2/conf-available/proxy-accounts.conf
sed -i 's|STALE_ADDR_AP061|127.0.0.1:9200/accounts|g' /etc/apache2/conf-available/proxy-accounts.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-accounts.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP061`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
