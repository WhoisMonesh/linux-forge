# [Change Request] PodChaos Experiment: ci (chaos)

Production change ticket **CR-6531** requires bringing **`PodChaos Experiment: ci (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/ci.yaml`
- **Required state:** Must enforce **`name: kill-ci`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/ci.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
