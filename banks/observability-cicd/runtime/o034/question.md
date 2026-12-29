# [Change Request] Loki Log Shipper Pipeline: billing-trace

Production change ticket **CR-7347** requires bringing **`Loki Log Shipper Pipeline: billing-trace`** back into baseline compliance.

- **Target config:** `/opt/logging/billing-trace.yml`
- **Required state:** Must enforce **`name: billing-trace`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/logging/billing-trace.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
