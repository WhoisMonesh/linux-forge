```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/CronJobMissed.yml
groups:
  - name: CronJobMissed
    rules:
      - alert: CronJobMissed
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/CronJobMissed.yml
```
