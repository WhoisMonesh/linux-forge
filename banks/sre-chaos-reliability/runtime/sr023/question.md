# [Change Request] PodChaos Experiment: cms (chaos)

Production change ticket **CR-3648** requires bringing **`PodChaos Experiment: cms (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/cms.yaml`
- **Required state:** Must enforce **`name: kill-cms`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/cms.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
