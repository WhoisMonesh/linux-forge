```bash
grep -n 'alert: UnconfiguredServiceAlert_o014' /opt/prometheus/alerts/NginxReloadFailed.yml
sed -i 's|alert: UnconfiguredServiceAlert_o014|alert: NginxReloadFailed|g' /opt/prometheus/alerts/NginxReloadFailed.yml
promtool check config /opt/prometheus/alerts/NginxReloadFailed.yml
cat /opt/prometheus/alerts/NginxReloadFailed.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/NginxReloadFailed.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o014`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
