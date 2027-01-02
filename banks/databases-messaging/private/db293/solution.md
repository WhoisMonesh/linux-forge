```bash
grep -n 'autovacuum_off' /etc/elasticsearch/conf.d/inventory.yml
sed -i 's|autovacuum_off|network.host: 127.0.0.1|g' /etc/elasticsearch/conf.d/inventory.yml
cat /etc/elasticsearch/conf.d/inventory.yml
```

**Root cause & fix:** The pre-staged file `/etc/elasticsearch/conf.d/inventory.yml` contained a drifted/misconfigured value (`autovacuum_off`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
