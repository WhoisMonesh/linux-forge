# [Change Request] Prometheus Alert Rule: InstanceDown

> **Seeded Context:** Host `{{.node}}` · Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node IP `10.42.{{.octet}}.10`

Production change ticket **CR-6887** requires bringing **`Prometheus Alert Rule: InstanceDown`** back into baseline compliance.

- **Target config:** `/opt/prometheus/alerts/InstanceDown.yml`
- **Required state:** Must enforce **`alert: InstanceDown`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/prometheus/alerts/InstanceDown.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
