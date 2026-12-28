```bash
grep -n 'STALE_ADDR_AP097' /etc/apache2/conf-available/proxy-grpc.conf
sed -i 's|STALE_ADDR_AP097|127.0.0.1:9236/grpc|g' /etc/apache2/conf-available/proxy-grpc.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-grpc.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
