# [Staging Promotion Blocker] PAM Policy Drop-In: key (pam)

Release automation paused promotion for **PAM Policy Drop-In: key (pam)** (`IA304`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pam.d/custom-key`
- **Validation check:** Expects **`service: key`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pam.d/custom-key` in place.
- Re-verify the updated file contents and ensure no stale value remains.
