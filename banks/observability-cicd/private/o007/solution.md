```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/HighHTTP5xxRate.yml
groups:
  - name: HighHTTP5xxRate
    rules:
      - alert: HighHTTP5xxRate
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/HighHTTP5xxRate.yml
```
