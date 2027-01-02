```bash
grep -n 'alert: UnconfiguredServiceAlert_o006' /opt/prometheus/alerts/SSLCertExpiringSoon.yml
sed -i 's|alert: UnconfiguredServiceAlert_o006|alert: SSLCertExpiringSoon|g' /opt/prometheus/alerts/SSLCertExpiringSoon.yml
promtool check config /opt/prometheus/alerts/SSLCertExpiringSoon.yml
cat /opt/prometheus/alerts/SSLCertExpiringSoon.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/SSLCertExpiringSoon.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o006`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
