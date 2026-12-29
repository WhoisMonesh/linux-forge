```bash
grep -n 'deprecated_mw_val' /etc/security/limits.d/redis.conf
sed -i 's|deprecated_mw_val|redis soft nofile 32768|g' /etc/security/limits.d/redis.conf
cat /etc/security/limits.d/redis.conf
```

**Root cause & fix:** The pre-staged file `/etc/security/limits.d/redis.conf` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
