# [Change Request] PodChaos Experiment: hr (chaos)

Production change ticket **CR-7168** requires bringing **`PodChaos Experiment: hr (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/hr.yaml`
- **Required state:** Must enforce **`name: kill-hr`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/hr.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
