```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/NginxDown.yml
groups:
  - name: NginxDown
    rules:
      - alert: NginxDown
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/NginxDown.yml
```
