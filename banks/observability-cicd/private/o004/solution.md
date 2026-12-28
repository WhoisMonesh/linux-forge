```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/InodeExhaustion.yml
groups:
  - name: InodeExhaustion
    rules:
      - alert: InodeExhaustion
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/InodeExhaustion.yml
```
