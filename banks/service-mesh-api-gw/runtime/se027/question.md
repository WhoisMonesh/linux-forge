# [Change Request] Istio VirtualService: data (istio)

Production change ticket **CR-5541** requires bringing **`Istio VirtualService: data (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-data.yaml`
- **Required state:** Must enforce **`data.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-data.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
