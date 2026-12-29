**Where to look:** Inspect `/opt/monitoring/prometheus.yml`, `/opt/monitoring/alerts.yml`, and `/opt/monitoring/alertmanager.json`.

---

**How to inspect:** Run `cat /opt/monitoring/prometheus.yml /opt/monitoring/alerts.yml /opt/monitoring/alertmanager.json`.

---

**Fix strategy:** Restore `scrape_interval: 15s`, alert `for: 5m`, and JSON `receiver` to `pagerduty-prod`.
