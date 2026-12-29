# [Change Request] Loki Log Shipper Pipeline: postgres-slow

Production change ticket **CR-4011** requires bringing **`Loki Log Shipper Pipeline: postgres-slow`** back into baseline compliance.

- **Target config:** `/opt/logging/postgres-slow.yml`
- **Required state:** Must enforce **`name: postgres-slow`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/logging/postgres-slow.yml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
