```bash
grep -n 'STALE_ADDR_AP087' /etc/apache2/conf-available/proxy-feed.conf
sed -i 's|STALE_ADDR_AP087|127.0.0.1:9226/feed|g' /etc/apache2/conf-available/proxy-feed.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-feed.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
