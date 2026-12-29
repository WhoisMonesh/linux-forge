# [Change Request] Istio VirtualService: grpc (istio)

Production change ticket **CR-1087** requires bringing **`Istio VirtualService: grpc (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-grpc.yaml`
- **Required state:** Must enforce **`grpc.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-grpc.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
