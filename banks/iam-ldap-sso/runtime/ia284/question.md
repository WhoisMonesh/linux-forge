# [Staging Promotion Blocker] PAM Policy Drop-In: file (pam)

Release automation paused promotion for **PAM Policy Drop-In: file (pam)** (`IA284`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pam.d/custom-file`
- **Validation check:** Expects **`service: file`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pam.d/custom-file` in place.
- Re-verify the updated file contents and ensure no stale value remains.
