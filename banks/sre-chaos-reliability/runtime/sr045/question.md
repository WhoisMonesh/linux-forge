# [Change Request] PodChaos Experiment: grpc (chaos)

Production change ticket **CR-6661** requires bringing **`PodChaos Experiment: grpc (chaos)`** back into baseline compliance.

- **Target config:** `/opt/chaos/pod/grpc.yaml`
- **Required state:** Must enforce **`name: kill-grpc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/chaos/pod/grpc.yaml` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
