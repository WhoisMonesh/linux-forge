# [Change Request] Kong Declarative Route: inv (kong)

Production change ticket **CR-1431** requires bringing **`Kong Declarative Route: inv (kong)`** back into baseline compliance.

- **Target config:** `/etc/kong/routes/inv.yaml`
- **Required state:** Must enforce **`name: inv-svc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kong/routes/inv.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
