# [Change Request] Kong Declarative Route: form (kong)

Production change ticket **CR-6731** requires bringing **`Kong Declarative Route: form (kong)`** back into baseline compliance.

- **Target config:** `/etc/kong/routes/form.yaml`
- **Required state:** Must enforce **`name: form-svc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kong/routes/form.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
