```bash
grep -n 'alert: UnconfiguredServiceAlert_o019' /opt/prometheus/alerts/OOMKillDetected.yml
sed -i 's|alert: UnconfiguredServiceAlert_o019|alert: OOMKillDetected|g' /opt/prometheus/alerts/OOMKillDetected.yml
promtool check config /opt/prometheus/alerts/OOMKillDetected.yml
cat /opt/prometheus/alerts/OOMKillDetected.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/OOMKillDetected.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o019`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
