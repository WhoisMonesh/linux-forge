```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/OOMKillDetected.yml
groups:
  - name: OOMKillDetected
    rules:
      - alert: OOMKillDetected
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/OOMKillDetected.yml
```
