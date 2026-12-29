# [Change Request] Istio VirtualService: docs (istio)

Production change ticket **CR-8361** requires bringing **`Istio VirtualService: docs (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-docs.yaml`
- **Required state:** Must enforce **`docs.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-docs.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
