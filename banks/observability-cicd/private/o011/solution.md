```bash
grep -n 'alert: UnconfiguredServiceAlert_o011' /opt/prometheus/alerts/RedisMemoryFull.yml
sed -i 's|alert: UnconfiguredServiceAlert_o011|alert: RedisMemoryFull|g' /opt/prometheus/alerts/RedisMemoryFull.yml
promtool check config /opt/prometheus/alerts/RedisMemoryFull.yml
cat /opt/prometheus/alerts/RedisMemoryFull.yml
```

**Root cause & fix:** The pre-staged file `/opt/prometheus/alerts/RedisMemoryFull.yml` contained a drifted/misconfigured value (`alert: UnconfiguredServiceAlert_o011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
