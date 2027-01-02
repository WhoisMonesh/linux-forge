```bash
grep -n 'alert: UnconfiguredServiceAlert_o007' /opt/prometheus/alerts/HighHTTP5xxRate.yml
sed -i 's|alert: UnconfiguredServiceAlert_o007|alert: HighHTTP5xxRate|g' /opt/prometheus/alerts/HighHTTP5xxRate.yml
promtool check config /opt/prometheus/alerts/HighHTTP5xxRate.yml
cat /opt/prometheus/alerts/HighHTTP5xxRate.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/HighHTTP5xxRate.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o007`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
