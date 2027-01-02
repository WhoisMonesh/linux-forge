```bash
grep -n 'alert: UnconfiguredServiceAlert_o018' /opt/prometheus/alerts/NodeLoadTooHigh.yml
sed -i 's|alert: UnconfiguredServiceAlert_o018|alert: NodeLoadTooHigh|g' /opt/prometheus/alerts/NodeLoadTooHigh.yml
promtool check config /opt/prometheus/alerts/NodeLoadTooHigh.yml
cat /opt/prometheus/alerts/NodeLoadTooHigh.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/NodeLoadTooHigh.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
