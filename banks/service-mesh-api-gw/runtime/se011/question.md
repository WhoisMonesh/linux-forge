# [Change Request] Istio VirtualService: bill (istio)

Production change ticket **CR-6713** requires bringing **`Istio VirtualService: bill (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-bill.yaml`
- **Required state:** Must enforce **`bill.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-bill.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
