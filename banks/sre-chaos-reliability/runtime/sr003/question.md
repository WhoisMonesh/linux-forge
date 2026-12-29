# [Change Request] PodChaos Experiment: alert (chaos)

Production change ticket **CR-2039** requires bringing **`PodChaos Experiment: alert (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/alert.yaml`
- **Required state:** Must enforce **`name: kill-alert`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/alert.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
