# [Change Request] Kong Declarative Route: kiosk (kong)

Production change ticket **CR-4880** requires bringing **`Kong Declarative Route: kiosk (kong)`** back into baseline compliance.

- **Target config:** `/etc/kong/routes/kiosk.yaml`
- **Required state:** Must enforce **`name: kiosk-svc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/kong/routes/kiosk.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
