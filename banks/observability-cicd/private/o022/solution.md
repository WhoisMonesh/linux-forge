```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/BackupFailed.yml
groups:
  - name: BackupFailed
    rules:
      - alert: BackupFailed
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/BackupFailed.yml
```
