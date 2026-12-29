# [Change Request] PodChaos Experiment: db (chaos)

Production change ticket **CR-5028** requires bringing **`PodChaos Experiment: db (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/db.yaml`
- **Required state:** Must enforce **`name: kill-db`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/db.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
