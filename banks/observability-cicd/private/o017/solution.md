```bash
grep -n 'alert: UnconfiguredServiceAlert_o017' /opt/prometheus/alerts/SystemdUnitFailed.yml
sed -i 's|alert: UnconfiguredServiceAlert_o017|alert: SystemdUnitFailed|g' /opt/prometheus/alerts/SystemdUnitFailed.yml
promtool check config /opt/prometheus/alerts/SystemdUnitFailed.yml
cat /opt/prometheus/alerts/SystemdUnitFailed.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/SystemdUnitFailed.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o017`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
