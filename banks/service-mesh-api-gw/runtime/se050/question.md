# [Change Request] Istio VirtualService: iam (istio)

Production change ticket **CR-3242** requires bringing **`Istio VirtualService: iam (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-iam.yaml`
- **Required state:** Must enforce **`iam.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-iam.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
