```bash
grep -n 'STALE_ADDR_AP117' /etc/apache2/conf-available/proxy-notify.conf
sed -i 's|STALE_ADDR_AP117|127.0.0.1:9256/notify|g' /etc/apache2/conf-available/proxy-notify.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-notify.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP117`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
