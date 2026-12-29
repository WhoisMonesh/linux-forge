# [Change Request] PodChaos Experiment: inv (chaos)

Production change ticket **CR-7538** requires bringing **`PodChaos Experiment: inv (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/inv.yaml`
- **Required state:** Must enforce **`name: kill-inv`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/inv.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
