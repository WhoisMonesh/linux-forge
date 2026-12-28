```bash
grep -n 'LEGACY_MAX_CONN_10' /etc/postgresql/16/main/conf.d/crm.conf
sed -i 's|LEGACY_MAX_CONN_10|max_connections = 200|g' /etc/postgresql/16/main/conf.d/crm.conf
cat /etc/postgresql/16/main/conf.d/crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/postgresql/16/main/conf.d/crm.conf` contained a drifted/misconfigured value (`LEGACY_MAX_CONN_10`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
