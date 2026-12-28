```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/SSLCertExpiringSoon.yml
groups:
  - name: SSLCertExpiringSoon
    rules:
      - alert: SSLCertExpiringSoon
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/SSLCertExpiringSoon.yml
```
