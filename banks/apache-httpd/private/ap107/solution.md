```bash
grep -n 'STALE_ADDR_AP107' /etc/apache2/conf-available/proxy-ledger.conf
sed -i 's|STALE_ADDR_AP107|127.0.0.1:9246/ledger|g' /etc/apache2/conf-available/proxy-ledger.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-ledger.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP107`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
