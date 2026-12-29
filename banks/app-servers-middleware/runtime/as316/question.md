# [Staging Promotion Blocker] Varnish Cache Backend: graphql (varnish)

Release automation paused promotion for **Varnish Cache Backend: graphql (varnish)** (`AS316`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/varnish/vcl.d/graphql.vcl`
- **Validation check:** Expects **`8816`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/varnish/vcl.d/graphql.vcl` in place.
- Re-verify the updated file contents and ensure no stale value remains.
