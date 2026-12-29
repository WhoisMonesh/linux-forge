# [Change Request] DR Game-Day Checklist: chat (gameday)

Production change ticket **CR-5070** requires bringing **`DR Game-Day Checklist: chat (gameday)`** back into baseline compliance.

- **Target config:** `/opt/sre/gameday/chat.md`
- **Required state:** Must enforce **`Game Day: chat`** without stripping existing production sections.

**Acceptance Criteria:**
- Locate the misconfigured entry in `/opt/sre/gameday/chat.md` and apply a surgical in-place fix.
- Verify syntax and file integrity before marking complete.
