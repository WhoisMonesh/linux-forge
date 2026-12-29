# [Staging Promotion Blocker] Varnish Cache Backend: files (varnish)

Release automation paused promotion for **Varnish Cache Backend: files (varnish)** (`AS308`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/varnish/vcl.d/files.vcl`
- **Validation check:** Expects **`8808`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/varnish/vcl.d/files.vcl` in place.
- Re-verify the updated file contents and ensure no stale value remains.
