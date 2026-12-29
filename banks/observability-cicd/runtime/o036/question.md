# [Change Request] Loki Log Shipper Pipeline: auth-events

Production change ticket **CR-8879** requires bringing **`Loki Log Shipper Pipeline: auth-events`** back into baseline compliance.

- **Target config:** `/opt/logging/auth-events.yml`
- **Required state:** Must enforce **`name: auth-events`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/logging/auth-events.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
