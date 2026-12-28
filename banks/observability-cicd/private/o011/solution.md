```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/RedisMemoryFull.yml
groups:
  - name: RedisMemoryFull
    rules:
      - alert: RedisMemoryFull
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/RedisMemoryFull.yml
```
