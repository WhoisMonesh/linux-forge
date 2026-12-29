# [Change Request] Istio VirtualService: dns (istio)

Production change ticket **CR-8957** requires bringing **`Istio VirtualService: dns (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-dns.yaml`
- **Required state:** Must enforce **`dns.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-dns.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
