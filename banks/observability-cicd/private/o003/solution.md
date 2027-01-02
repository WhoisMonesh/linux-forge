```bash
grep -n 'alert: UnconfiguredServiceAlert_o003' /opt/prometheus/alerts/DiskSpaceLow.yml
sed -i 's|alert: UnconfiguredServiceAlert_o003|alert: DiskSpaceLow|g' /opt/prometheus/alerts/DiskSpaceLow.yml
promtool check config /opt/prometheus/alerts/DiskSpaceLow.yml
cat /opt/prometheus/alerts/DiskSpaceLow.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/DiskSpaceLow.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o003`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
