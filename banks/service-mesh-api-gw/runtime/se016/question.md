# [Change Request] Istio VirtualService: calc (istio)

Production change ticket **CR-7260** requires bringing **`Istio VirtualService: calc (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-calc.yaml`
- **Required state:** Must enforce **`calc.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-calc.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
