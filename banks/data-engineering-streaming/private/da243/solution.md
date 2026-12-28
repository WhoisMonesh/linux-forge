```bash
grep -n 'LEGACY_DRIFT_DA243' /opt/data/clickhouse/kiosk.sql
sed -i 's|LEGACY_DRIFT_DA243|kiosk_logs|g' /opt/data/clickhouse/kiosk.sql
cat /opt/data/clickhouse/kiosk.sql
```

**Root cause & fix:** The pre-staged file `/opt/data/clickhouse/kiosk.sql` contained a drifted/misconfigured value (`LEGACY_DRIFT_DA243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
