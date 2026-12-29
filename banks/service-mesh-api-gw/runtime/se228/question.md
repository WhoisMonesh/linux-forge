# [Change Request] Kong Declarative Route: geo (kong)

Production change ticket **CR-4263** requires bringing **`Kong Declarative Route: geo (kong)`** back into baseline compliance.

- **Target config:** `/etc/kong/routes/geo.yaml`
- **Required state:** Must enforce **`name: geo-svc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kong/routes/geo.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
