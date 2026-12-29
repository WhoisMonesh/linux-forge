# [Change Request] Kong Declarative Route: key (kong)

Production change ticket **CR-2408** requires bringing **`Kong Declarative Route: key (kong)`** back into baseline compliance.

- **Target config:** `/etc/kong/routes/key.yaml`
- **Required state:** Must enforce **`name: key-svc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kong/routes/key.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
