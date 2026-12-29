# [Change Request] K8s Secret: tls-cert

Production change ticket **CR-7416** requires bringing **`K8s Secret: tls-cert`** back into baseline compliance.

- **Target config:** `/opt/k8s/secret-tls-cert.yaml`
- **Required state:** Must enforce **`kind: Secret`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/k8s/secret-tls-cert.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
