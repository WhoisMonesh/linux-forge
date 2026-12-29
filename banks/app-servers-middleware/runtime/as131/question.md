# [Staging Promotion Blocker] Gunicorn WSGI Worker: cart (gunicorn)

Release automation paused promotion for **Gunicorn WSGI Worker: cart (gunicorn)** (`AS131`) due to a configuration mismatch.

- **Blocked artifact:** `/etc/gunicorn.d/cart.py`
- **Validation check:** Expects **`8631`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/etc/gunicorn.d/cart.py` in place.
- Re-verify the updated file contents and ensure no stale value remains.
