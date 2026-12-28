```bash
grep -n 'STALE_ADDR_AP114' /etc/apache2/conf-available/proxy-members.conf
sed -i 's|STALE_ADDR_AP114|127.0.0.1:9253/members|g' /etc/apache2/conf-available/proxy-members.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-members.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP114`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
