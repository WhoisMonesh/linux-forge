# [Change Request] DR Game-Day Checklist: grpc (gameday)

Production change ticket **CR-8123** requires bringing **`DR Game-Day Checklist: grpc (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/grpc.md`
- **Required state:** Must enforce **`Game Day: grpc`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/grpc.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
