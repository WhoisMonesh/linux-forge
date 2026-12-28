```bash
grep -n 'STALE_ADDR_AP066' /etc/apache2/conf-available/proxy-audit.conf
sed -i 's|STALE_ADDR_AP066|127.0.0.1:9205/audit|g' /etc/apache2/conf-available/proxy-audit.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-audit.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
