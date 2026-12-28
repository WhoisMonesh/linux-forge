```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/HighLatencyP99.yml
groups:
  - name: HighLatencyP99
    rules:
      - alert: HighLatencyP99
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/HighLatencyP99.yml
```
