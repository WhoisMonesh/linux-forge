# [Change Request] PodChaos Experiment: cli (chaos)

Production change ticket **CR-3408** requires bringing **`PodChaos Experiment: cli (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/cli.yaml`
- **Required state:** Must enforce **`name: kill-cli`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/cli.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
