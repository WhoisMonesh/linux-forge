# [Change Request] Istio VirtualService: hook (istio)

Production change ticket **CR-8896** requires bringing **`Istio VirtualService: hook (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-hook.yaml`
- **Required state:** Must enforce **`hook.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-hook.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
