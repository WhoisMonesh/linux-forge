# [Change Request] PodChaos Experiment: dns (chaos)

Production change ticket **CR-4801** requires bringing **`PodChaos Experiment: dns (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/dns.yaml`
- **Required state:** Must enforce **`name: kill-dns`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/dns.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
