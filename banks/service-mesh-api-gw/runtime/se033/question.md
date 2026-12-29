# [Change Request] Istio VirtualService: evt (istio)

Production change ticket **CR-7855** requires bringing **`Istio VirtualService: evt (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-evt.yaml`
- **Required state:** Must enforce **`evt.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-evt.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
