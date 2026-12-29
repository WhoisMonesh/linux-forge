# [Change Request] Istio VirtualService: cli (istio)

Production change ticket **CR-3350** requires bringing **`Istio VirtualService: cli (istio)`** back into baseline compliance.

- **Target config:** `/opt/mesh/istio/vs-cli.yaml`
- **Required state:** Must enforce **`cli.svc.cluster.local`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/istio/vs-cli.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
