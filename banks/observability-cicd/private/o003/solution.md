```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/DiskSpaceLow.yml
groups:
  - name: DiskSpaceLow
    rules:
      - alert: DiskSpaceLow
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/DiskSpaceLow.yml
```
