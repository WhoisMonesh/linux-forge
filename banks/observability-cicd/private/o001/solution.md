```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/HighCPUUsage.yml
groups:
  - name: HighCPUUsage
    rules:
      - alert: HighCPUUsage
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/HighCPUUsage.yml
```
