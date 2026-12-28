```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/NodeLoadTooHigh.yml
groups:
  - name: NodeLoadTooHigh
    rules:
      - alert: NodeLoadTooHigh
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/NodeLoadTooHigh.yml
```
