```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/SystemdUnitFailed.yml
groups:
  - name: SystemdUnitFailed
    rules:
      - alert: SystemdUnitFailed
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/SystemdUnitFailed.yml
```
