# [Change Request] Istio mTLS PeerAuth: job (mtls)

Production change ticket **CR-5664** requires bringing **`Istio mTLS PeerAuth: job (mtls)`** back into baseline compliance.

- **Target config:** `/opt/mesh/mtls/pa-job.yaml`
- **Required state:** Must enforce **`name: job-strict`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/mesh/mtls/pa-job.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
