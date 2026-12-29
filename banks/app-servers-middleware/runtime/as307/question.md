# [Post-Deploy Regression] Varnish Cache Backend: feed (varnish)

Following the latest release window, canary verification caught a regression on **Varnish Cache Backend: feed (varnish)** (`AS307`).

- **Host / File:** `/etc/varnish/vcl.d/feed.vcl`
- **Expected baseline:** **`8807`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/varnish/vcl.d/feed.vcl` without replacing the entire file with a stub.
- Restore **`8807`** and confirm the configuration parses cleanly.
