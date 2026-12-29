# [Staging Promotion Blocker] Varnish Cache Backend: billing (varnish)

Release automation paused promotion for **Varnish Cache Backend: billing (varnish)** (`AS288`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/varnish/vcl.d/billing.vcl`
- **Validation check:** Expects **`8788`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/varnish/vcl.d/billing.vcl` in place.
- Re-verify the updated file contents and ensure no stale value remains.
