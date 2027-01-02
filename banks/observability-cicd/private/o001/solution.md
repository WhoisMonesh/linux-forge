```bash
grep -n 'alert: UnconfiguredServiceAlert_o001' /opt/prometheus/alerts/HighCPUUsage.yml
sed -i 's|alert: UnconfiguredServiceAlert_o001|alert: HighCPUUsage|g' /opt/prometheus/alerts/HighCPUUsage.yml
promtool check config /opt/prometheus/alerts/HighCPUUsage.yml
cat /opt/prometheus/alerts/HighCPUUsage.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/HighCPUUsage.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
