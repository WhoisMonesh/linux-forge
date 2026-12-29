# [Change Request] Kong Declarative Route: git (kong)

Production change ticket **CR-9570** requires bringing **`Kong Declarative Route: git (kong)`** back into baseline compliance.

- **Target config:** `/etc/kong/routes/git.yaml`
- **Required state:** Must enforce **`name: git-svc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kong/routes/git.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
