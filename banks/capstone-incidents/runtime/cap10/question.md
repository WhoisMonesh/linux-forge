# [SEV-1] Observability Blindspot: Prometheus + Alerts + Alertmanager

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

On-call stopped receiving pages because scraping and alert routing were misconfigured.

**Scope & Acceptance Criteria:**
1. Update `/opt/monitoring/prometheus.yml` so `scrape_interval` is `15s`.
2. Update `/opt/monitoring/alerts.yml` so `for` duration is `5m`.
3. Update `/opt/monitoring/alertmanager.json` so `receiver` is `pagerduty-prod`.
