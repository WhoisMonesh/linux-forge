# [Staging Promotion Blocker] On-Call Incident Runbook: cart (runbook)

Release automation paused promotion for **On-Call Incident Runbook: cart (runbook)** (`SR203`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/sre/runbooks/cart.md`
- **Validation check:** Expects **`Runbook: cart`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/sre/runbooks/cart.md` in place.
- Re-verify the updated file contents and ensure no stale value remains.
