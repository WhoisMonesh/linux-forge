# [Change Request] PodChaos Experiment: key (chaos)

Production change ticket **CR-9171** requires bringing **`PodChaos Experiment: key (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/key.yaml`
- **Required state:** Must enforce **`name: kill-key`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/key.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
