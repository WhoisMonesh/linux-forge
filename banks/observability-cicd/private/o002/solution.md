```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/HighMemoryUsage.yml
groups:
  - name: HighMemoryUsage
    rules:
      - alert: HighMemoryUsage
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/HighMemoryUsage.yml
```
