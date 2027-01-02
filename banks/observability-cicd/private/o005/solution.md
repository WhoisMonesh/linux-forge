```bash
grep -n 'alert: UnconfiguredServiceAlert_o005' /opt/prometheus/alerts/InstanceDown.yml
sed -i 's|alert: UnconfiguredServiceAlert_o005|alert: InstanceDown|g' /opt/prometheus/alerts/InstanceDown.yml
promtool check config /opt/prometheus/alerts/InstanceDown.yml
cat /opt/prometheus/alerts/InstanceDown.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/InstanceDown.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
