```bash
grep -n 'LEGACY_DRIFT_DA153' /opt/data/dbt/models/dns.sql
sed -i 's|LEGACY_DRIFT_DA153|raw.dns_events|g' /opt/data/dbt/models/dns.sql
cat /opt/data/dbt/models/dns.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/dbt/models/dns.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA153`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
