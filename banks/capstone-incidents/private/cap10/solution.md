```bash
sed -i 's|scrape_interval: 10m|scrape_interval: 15s|g' /opt/monitoring/prometheus.yml
sed -i 's|for: 6h|for: 5m|g' /opt/monitoring/alerts.yml
sed -i 's|null-sink|pagerduty-prod|g' /opt/monitoring/alertmanager.json
cat /opt/monitoring/prometheus.yml /opt/monitoring/alertmanager.json
```

**Root cause & fix:** Excessive `10m` scrape intervals, a `6h` alert delay, and `null-sink` routing silently suppressed production pages.
