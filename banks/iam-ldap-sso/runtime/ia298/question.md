# [Staging Promotion Blocker] PAM Policy Drop-In: iam (pam)

Release automation paused promotion for **PAM Policy Drop-In: iam (pam)** (`IA298`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pam.d/custom-iam`
- **Validation check:** Expects **`service: iam`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pam.d/custom-iam` in place.
- Re-verify the updated file contents and ensure no stale value remains.
