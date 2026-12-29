# [Post-Deploy Regression] Varnish Cache Backend: geo (varnish)

Following the latest release window, canary verification caught a regression on **Varnish Cache Backend: geo (varnish)** (`AS315`).

- **Host / File:** `/etc/varnish/vcl.d/geo.vcl`
- **Expected baseline:** **`8815`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/varnish/vcl.d/geo.vcl` without replacing the entire file with a stub.
- Restore **`8815`** and confirm the configuration parses cleanly.
