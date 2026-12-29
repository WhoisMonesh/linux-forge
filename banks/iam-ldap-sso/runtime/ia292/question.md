# [Staging Promotion Blocker] PAM Policy Drop-In: gql (pam)

Release automation paused promotion for **PAM Policy Drop-In: gql (pam)** (`IA292`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/pam.d/custom-gql`
- **Validation check:** Expects **`service: gql`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/pam.d/custom-gql` in place.
- Re-verify the updated file contents and ensure no stale value remains.
