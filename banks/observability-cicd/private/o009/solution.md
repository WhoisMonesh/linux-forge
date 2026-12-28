```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/PostgresDown.yml
groups:
  - name: PostgresDown
    rules:
      - alert: PostgresDown
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/PostgresDown.yml
```
