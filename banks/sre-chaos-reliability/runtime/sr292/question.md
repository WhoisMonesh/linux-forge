# [Change Request] DR Game-Day Checklist: gql (gameday)

Production change ticket **CR-5856** requires bringing **`DR Game-Day Checklist: gql (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/gql.md`
- **Required state:** Must enforce **`Game Day: gql`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/gql.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
