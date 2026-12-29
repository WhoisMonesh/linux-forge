# [Change Request] CoreDNS Corefile Block for horizon.local

Production change ticket **CR-9180** requires bringing **`CoreDNS Corefile Block for horizon.local`** back into baseline compliance.

- **Target config:** `/etc/coredns/conf.d/horizon.corefile`
- **Required state:** Must enforce **`horizon.local:53`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/coredns/conf.d/horizon.corefile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
