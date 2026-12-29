# [Change Request] Kong Declarative Route: app (kong)

Production change ticket **CR-5563** requires bringing **`Kong Declarative Route: app (kong)`** back into baseline compliance.

- **Target config:** `/etc/kong/routes/app.yaml`
- **Required state:** Must enforce **`name: app-svc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kong/routes/app.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
