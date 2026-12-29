# [Staging Promotion Blocker] PAM Policy Drop-In: calc (pam)

Release automation paused promotion for **PAM Policy Drop-In: calc (pam)** (`IA264`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pam.d/custom-calc`
- **Validation check:** Expects **`service: calc`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pam.d/custom-calc` in place.
- Re-verify the updated file contents and ensure no stale value remains.
