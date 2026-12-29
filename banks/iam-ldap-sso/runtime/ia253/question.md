# [Staging Promotion Blocker] PAM Policy Drop-In: app (pam)

Release automation paused promotion for **PAM Policy Drop-In: app (pam)** (`IA253`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pam.d/custom-app`
- **Validation check:** Expects **`service: app`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pam.d/custom-app` in place.
- Re-verify the updated file contents and ensure no stale value remains.
