```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/InstanceDown.yml
groups:
  - name: InstanceDown
    rules:
      - alert: InstanceDown
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/InstanceDown.yml
```
