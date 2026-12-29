# [Staging Promotion Blocker] PAM Policy Drop-In: cert (pam)

Release automation paused promotion for **PAM Policy Drop-In: cert (pam)** (`IA267`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pam.d/custom-cert`
- **Validation check:** Expects **`service: cert`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pam.d/custom-cert` in place.
- Re-verify the updated file contents and ensure no stale value remains.
