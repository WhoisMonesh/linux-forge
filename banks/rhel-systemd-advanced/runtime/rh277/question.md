# [Staging Promotion Blocker] udev Device Rule: dns (udev)

Release automation paused promotion for **udev Device Rule: dns (udev)** (`RH277`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/udev/rules.d/99-dns.rules`
- **Validation check:** Expects **`ID_SERIAL}=="dns"`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/udev/rules.d/99-dns.rules` in place.
- Re-verify the updated file contents and ensure no stale value remains.
