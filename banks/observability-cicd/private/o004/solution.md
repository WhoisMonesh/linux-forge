```bash
grep -n 'alert: UnconfiguredServiceAlert_o004' /opt/prometheus/alerts/InodeExhaustion.yml
sed -i 's|alert: UnconfiguredServiceAlert_o004|alert: InodeExhaustion|g' /opt/prometheus/alerts/InodeExhaustion.yml
promtool check config /opt/prometheus/alerts/InodeExhaustion.yml
cat /opt/prometheus/alerts/InodeExhaustion.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/InodeExhaustion.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o004`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
