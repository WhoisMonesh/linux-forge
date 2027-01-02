```bash
grep -n 'autovacuum_off' /etc/redis/conf.d/downloads.conf
sed -i 's|autovacuum_off|bind 127.0.0.1|g' /etc/redis/conf.d/downloads.conf
cat /etc/redis/conf.d/downloads.conf
```

**Root cause & fix:** The pre-staged file `/etc/redis/conf.d/downloads.conf` contained a drifted/misconfigured value (`autovacuum_off`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
