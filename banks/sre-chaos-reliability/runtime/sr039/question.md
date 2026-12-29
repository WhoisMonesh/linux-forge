# [Change Request] PodChaos Experiment: flow (chaos)

Production change ticket **CR-2623** requires bringing **`PodChaos Experiment: flow (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/flow.yaml`
- **Required state:** Must enforce **`name: kill-flow`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/flow.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
