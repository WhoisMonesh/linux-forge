```bash
grep -n 'alert: UnconfiguredServiceAlert_o012' /opt/prometheus/alerts/RedisDown.yml
sed -i 's|alert: UnconfiguredServiceAlert_o012|alert: RedisDown|g' /opt/prometheus/alerts/RedisDown.yml
promtool check config /opt/prometheus/alerts/RedisDown.yml
cat /opt/prometheus/alerts/RedisDown.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/RedisDown.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o012`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
