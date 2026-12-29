# [Change Request] Kong Declarative Route: db (kong)

Production change ticket **CR-6214** requires bringing **`Kong Declarative Route: db (kong)`** back into baseline compliance.

- **Target config:** `/etc/kong/routes/db.yaml`
- **Required state:** Must enforce **`name: db-svc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kong/routes/db.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
