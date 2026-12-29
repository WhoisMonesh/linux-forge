# [Change Request] PodChaos Experiment: calc (chaos)

Production change ticket **CR-4432** requires bringing **`PodChaos Experiment: calc (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/calc.yaml`
- **Required state:** Must enforce **`name: kill-calc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/calc.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
