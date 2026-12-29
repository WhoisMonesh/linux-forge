# [Staging Promotion Blocker] PAM Policy Drop-In: mail (pam)

Release automation paused promotion for **PAM Policy Drop-In: mail (pam)** (`IA307`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pam.d/custom-mail`
- **Validation check:** Expects **`service: mail`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pam.d/custom-mail` in place.
- Re-verify the updated file contents and ensure no stale value remains.
