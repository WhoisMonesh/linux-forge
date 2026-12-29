# [Staging Promotion Blocker] Varnish Cache Backend: config (varnish)

Release automation paused promotion for **Varnish Cache Backend: config (varnish)** (`AS297`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/varnish/vcl.d/config.vcl`
- **Validation check:** Expects **`8797`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/varnish/vcl.d/config.vcl` in place.
- Re-verify the updated file contents and ensure no stale value remains.
