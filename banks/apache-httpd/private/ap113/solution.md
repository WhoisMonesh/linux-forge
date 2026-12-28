```bash
grep -n 'STALE_ADDR_AP113' /etc/apache2/conf-available/proxy-media.conf
sed -i 's|STALE_ADDR_AP113|127.0.0.1:9252/media|g' /etc/apache2/conf-available/proxy-media.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-media.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
