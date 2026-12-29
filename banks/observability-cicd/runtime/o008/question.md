# [SEV-2 Alert] Prometheus Alert Rule: HighLatencyP99

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Automated health checks flagged **Prometheus Alert Rule: HighLatencyP99** (`O008`) after a routine config audit.

- **Affected file:** `/opt/prometheus/alerts/HighLatencyP99.yml`
- **Symptom:** Service compliance verification failed because the expected setting **`alert: HighLatencyP99`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/prometheus/alerts/HighLatencyP99.yml` and remediate the faulty directive so **`alert: HighLatencyP99`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
