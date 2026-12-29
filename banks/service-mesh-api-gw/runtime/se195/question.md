# [Change Request] Kong Declarative Route: bak (kong)

Production change ticket **CR-7363** requires bringing **`Kong Declarative Route: bak (kong)`** back into baseline compliance.

- **Target config:** `/etc/kong/routes/bak.yaml`
- **Required state:** Must enforce **`name: bak-svc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kong/routes/bak.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
