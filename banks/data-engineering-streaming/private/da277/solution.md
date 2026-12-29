```bash
grep -n 'old_pipeline_dag' /opt/data/debezium/dns.json
sed -i 's|old_pipeline_dag|cdc-dns|g' /opt/data/debezium/dns.json
cat /opt/data/debezium/dns.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/dns.json` contained a drifted/misconfigured value (`old_pipeline_dag`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
