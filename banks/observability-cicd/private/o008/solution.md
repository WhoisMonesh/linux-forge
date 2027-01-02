```bash
grep -n 'alert: UnconfiguredServiceAlert_o008' /opt/prometheus/alerts/HighLatencyP99.yml
sed -i 's|alert: UnconfiguredServiceAlert_o008|alert: HighLatencyP99|g' /opt/prometheus/alerts/HighLatencyP99.yml
promtool check config /opt/prometheus/alerts/HighLatencyP99.yml
cat /opt/prometheus/alerts/HighLatencyP99.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/HighLatencyP99.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
