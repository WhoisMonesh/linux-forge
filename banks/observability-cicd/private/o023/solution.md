```bash
grep -n 'alert: UnconfiguredServiceAlert_o023' /opt/prometheus/alerts/DNSResolutionSlow.yml
sed -i 's|alert: UnconfiguredServiceAlert_o023|alert: DNSResolutionSlow|g' /opt/prometheus/alerts/DNSResolutionSlow.yml
promtool check config /opt/prometheus/alerts/DNSResolutionSlow.yml
cat /opt/prometheus/alerts/DNSResolutionSlow.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/DNSResolutionSlow.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
