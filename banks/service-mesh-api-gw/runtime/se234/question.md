# [Change Request] Kong Declarative Route: hook (kong)

Production change ticket **CR-5434** requires bringing **`Kong Declarative Route: hook (kong)`** back into baseline compliance.

- **Target config:** `/etc/kong/routes/hook.yaml`
- **Required state:** Must enforce **`name: hook-svc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kong/routes/hook.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
