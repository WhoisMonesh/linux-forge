# [Post-Deploy Regression] Varnish Cache Backend: hr (varnish)

Following the latest release window, canary verification caught a regression on **Varnish Cache Backend: hr (varnish)** (`AS319`).

- **Host / File:** `/etc/varnish/vcl.d/hr.vcl`
- **Expected baseline:** **`8819`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/varnish/vcl.d/hr.vcl` without replacing the entire file with a stub.
- Restore **`8819`** and confirm the configuration parses cleanly.
