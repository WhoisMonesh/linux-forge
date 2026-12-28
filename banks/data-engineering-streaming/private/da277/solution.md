```bash
grep -n 'LEGACY_DRIFT_DA277' /opt/data/debezium/dns.json
sed -i 's|LEGACY_DRIFT_DA277|cdc-dns|g' /opt/data/debezium/dns.json
cat /opt/data/debezium/dns.json
```

**Root cause & fix:** The pre-staged file `/opt/data/debezium/dns.json` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA277`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
