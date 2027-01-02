```bash
grep -n 'alert: UnconfiguredServiceAlert_o013' /opt/prometheus/alerts/NginxDown.yml
sed -i 's|alert: UnconfiguredServiceAlert_o013|alert: NginxDown|g' /opt/prometheus/alerts/NginxDown.yml
promtool check config /opt/prometheus/alerts/NginxDown.yml
cat /opt/prometheus/alerts/NginxDown.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/NginxDown.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o013`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
