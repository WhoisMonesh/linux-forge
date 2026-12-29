# [SEV-2 Alert] DR Game-Day Checklist: cart (gameday)

Automated health checks flagged **DR Game-Day Checklist: cart (gameday)** (`SR265`) after a routine config audit.

- **Affected file:** `/opt/sre/gameday/cart.md`
- **Symptom:** Service compliance verification failed because the expected setting **`Game Day: cart`** is missing or misconfigured.

**Acceptance Criteria:**
- Inspect `/opt/sre/gameday/cart.md` and remediate the faulty directive so **`Game Day: cart`** is active.
- Keep the surrounding configuration structure intact and validate before grading.
