```bash
mkdir -p /opt/prometheus/alerts
cat <<'EOF' > /opt/prometheus/alerts/PodCrashLooping.yml
groups:
  - name: PodCrashLooping
    rules:
      - alert: PodCrashLooping
        expr: up == 0
        for: 5m
EOF
promtool check config /opt/prometheus/alerts/PodCrashLooping.yml
```
