# [Staging Promotion Blocker] Varnish Cache Backend: export (varnish)

Release automation paused promotion for **Varnish Cache Backend: export (varnish)** (`AS306`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/varnish/vcl.d/export.vcl`
- **Validation check:** Expects **`8806`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/varnish/vcl.d/export.vcl` in place.
- Re-verify the updated file contents and ensure no stale value remains.
