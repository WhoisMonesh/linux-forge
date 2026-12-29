# [Staging Promotion Blocker] PAM Policy Drop-In: boot (pam)

Release automation paused promotion for **PAM Policy Drop-In: boot (pam)** (`IA261`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pam.d/custom-boot`
- **Validation check:** Expects **`service: boot`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pam.d/custom-boot` in place.
- Re-verify the updated file contents and ensure no stale value remains.
