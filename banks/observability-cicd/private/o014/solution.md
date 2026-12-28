```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/NginxReloadFailed.yml
groups:
  - name: NginxReloadFailed
    rules:
      - alert: NginxReloadFailed
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/NginxReloadFailed.yml
```
