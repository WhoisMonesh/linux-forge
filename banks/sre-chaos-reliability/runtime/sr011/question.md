# [Change Request] PodChaos Experiment: bill (chaos)

Production change ticket **CR-7791** requires bringing **`PodChaos Experiment: bill (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/bill.yaml`
- **Required state:** Must enforce **`name: kill-bill`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/bill.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
