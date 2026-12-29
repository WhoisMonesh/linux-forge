# [Change Request] Istio VirtualService: kiosk (istio)

Production change ticket **CR-2643** requires bringing **`Istio VirtualService: kiosk (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-kiosk.yaml`
- **Required state:** Must enforce **`kiosk.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-kiosk.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
