```bash
grep -n 'STALE_ADDR_AP069' /etc/apache2/conf-available/proxy-blog.conf
sed -i 's|STALE_ADDR_AP069|127.0.0.1:9208/blog|g' /etc/apache2/conf-available/proxy-blog.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-blog.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
