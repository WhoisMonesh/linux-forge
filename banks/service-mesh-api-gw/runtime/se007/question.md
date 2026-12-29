# [Change Request] Istio VirtualService: auth (istio)

Production change ticket **CR-4083** requires bringing **`Istio VirtualService: auth (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-auth.yaml`
- **Required state:** Must enforce **`auth.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-auth.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
