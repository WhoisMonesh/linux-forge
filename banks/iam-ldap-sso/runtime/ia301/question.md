# [Staging Promotion Blocker] PAM Policy Drop-In: ing (pam)

Release automation paused promotion for **PAM Policy Drop-In: ing (pam)** (`IA301`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pam.d/custom-ing`
- **Validation check:** Expects **`service: ing`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pam.d/custom-ing` in place.
- Re-verify the updated file contents and ensure no stale value remains.
