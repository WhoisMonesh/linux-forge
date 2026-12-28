```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/RedisDown.yml
groups:
  - name: RedisDown
    rules:
      - alert: RedisDown
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/RedisDown.yml
```
