# [Change Request] PodChaos Experiment: iam (chaos)

Production change ticket **CR-1817** requires bringing **`PodChaos Experiment: iam (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/iam.yaml`
- **Required state:** Must enforce **`name: kill-iam`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/iam.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
