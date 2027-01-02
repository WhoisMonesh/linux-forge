```bash
grep -n 'alert: UnconfiguredServiceAlert_o010' /opt/prometheus/alerts/PostgresConnectionsHigh.yml
sed -i 's|alert: UnconfiguredServiceAlert_o010|alert: PostgresConnectionsHigh|g' /opt/prometheus/alerts/PostgresConnectionsHigh.yml
promtool check config /opt/prometheus/alerts/PostgresConnectionsHigh.yml
cat /opt/prometheus/alerts/PostgresConnectionsHigh.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/PostgresConnectionsHigh.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
