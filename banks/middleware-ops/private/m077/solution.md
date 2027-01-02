```bash
grep -n 'keepalive_disabled' /etc/security/limits.d/pg.conf
sed -i 's|keepalive_disabled|postgres soft nofile 65536|g' /etc/security/limits.d/pg.conf
cat /etc/security/limits.d/pg.conf
```

**Root cause & fix:** The pre-staged file `/etc/security/limits.d/pg.conf` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
