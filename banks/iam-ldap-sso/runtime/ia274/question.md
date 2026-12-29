# [Staging Promotion Blocker] PAM Policy Drop-In: cron (pam)

Release automation paused promotion for **PAM Policy Drop-In: cron (pam)** (`IA274`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pam.d/custom-cron`
- **Validation check:** Expects **`service: cron`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pam.d/custom-cron` in place.
- Re-verify the updated file contents and ensure no stale value remains.
