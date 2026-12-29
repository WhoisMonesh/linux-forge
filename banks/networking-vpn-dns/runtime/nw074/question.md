# [Change Request] CoreDNS Corefile Block for cedar.local

Production change ticket **CR-3860** requires bringing **`CoreDNS Corefile Block for cedar.local`** back into baseline compliance.

- **Target config:** `/etc/coredns/conf.d/cedar.corefile`
- **Required state:** Must enforce **`cedar.local:53`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/etc/coredns/conf.d/cedar.corefile` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
