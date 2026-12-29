# [Change Request] Istio VirtualService: form (istio)

Production change ticket **CR-7535** requires bringing **`Istio VirtualService: form (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-form.yaml`
- **Required state:** Must enforce **`form.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-form.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
