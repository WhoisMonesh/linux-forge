```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/DNSResolutionSlow.yml
groups:
  - name: DNSResolutionSlow
    rules:
      - alert: DNSResolutionSlow
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/DNSResolutionSlow.yml
```
