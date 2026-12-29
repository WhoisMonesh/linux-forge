# [Change Request] PodChaos Experiment: auto (chaos)

Production change ticket **CR-9378** requires bringing **`PodChaos Experiment: auto (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/auto.yaml`
- **Required state:** Must enforce **`name: kill-auto`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/auto.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
