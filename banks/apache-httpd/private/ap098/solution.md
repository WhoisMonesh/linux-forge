```bash
grep -n 'STALE_ADDR_AP098' /etc/apache2/conf-available/proxy-helpdesk.conf
sed -i 's|STALE_ADDR_AP098|127.0.0.1:9237/helpdesk|g' /etc/apache2/conf-available/proxy-helpdesk.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-helpdesk.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
