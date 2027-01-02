```bash
grep -n 'alert: UnconfiguredServiceAlert_o002' /opt/prometheus/alerts/HighMemoryUsage.yml
sed -i 's|alert: UnconfiguredServiceAlert_o002|alert: HighMemoryUsage|g' /opt/prometheus/alerts/HighMemoryUsage.yml
promtool check config /opt/prometheus/alerts/HighMemoryUsage.yml
cat /opt/prometheus/alerts/HighMemoryUsage.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/HighMemoryUsage.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o002`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
