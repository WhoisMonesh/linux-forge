# [Change Request] Istio VirtualService: batch (istio)

Production change ticket **CR-3655** requires bringing **`Istio VirtualService: batch (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-batch.yaml`
- **Required state:** Must enforce **`batch.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-batch.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
