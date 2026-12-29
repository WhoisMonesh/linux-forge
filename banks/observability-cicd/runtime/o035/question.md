# [Change Request] Loki Log Shipper Pipeline: checkout-trace

Production change ticket **CR-7879** requires bringing **`Loki Log Shipper Pipeline: checkout-trace`** back into baseline compliance.

- **Target config:** `/opt/logging/checkout-trace.yml`
- **Required state:** Must enforce **`name: checkout-trace`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/logging/checkout-trace.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
