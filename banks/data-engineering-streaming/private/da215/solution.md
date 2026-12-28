```bash
grep -n 'LEGACY_DRIFT_DA215' /opt/data/clickhouse/dns.sql
sed -i 's|LEGACY_DRIFT_DA215|dns_logs|g' /opt/data/clickhouse/dns.sql
cat /opt/data/clickhouse/dns.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/dns.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA215`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
