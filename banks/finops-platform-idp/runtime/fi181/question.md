# [Change Request] KEDA ScaledObject: kiosk (keda)

Production change ticket **CR-6218** requires bringing **`KEDA ScaledObject: kiosk (keda)`** back into baseline compliance.

- **Target config:** `/opt/idp/keda/kiosk.yaml`
- **Required state:** Must enforce **`name: kiosk-scale`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/idp/keda/kiosk.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
