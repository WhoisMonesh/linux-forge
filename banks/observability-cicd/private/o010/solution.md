```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/PostgresConnectionsHigh.yml
groups:
  - name: PostgresConnectionsHigh
    rules:
      - alert: PostgresConnectionsHigh
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/PostgresConnectionsHigh.yml
```
