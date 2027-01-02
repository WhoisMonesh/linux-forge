```bash
grep -n 'keepalive_disabled' /etc/security/limits.d/redis.conf
sed -i 's|keepalive_disabled|redis soft nofile 32768|g' /etc/security/limits.d/redis.conf
cat /etc/security/limits.d/redis.conf
```

**Root cause & fix:** The pre-staged file `/etc/security/limits.d/redis.conf` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
