```bash
grep -n 'max_connections = 10' /etc/postgresql/16/main/conf.d/assets.conf
sed -i 's|max_connections = 10|max_connections = 200|g' /etc/postgresql/16/main/conf.d/assets.conf
cat /etc/postgresql/16/main/conf.d/assets.conf
```

**Root cause & fix:** The pre-staged file `/etc/postgresql/16/main/conf.d/assets.conf` contained a drifted/misconfigured value (`max_connections = 10`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
