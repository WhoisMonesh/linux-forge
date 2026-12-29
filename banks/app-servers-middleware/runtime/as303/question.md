# [Post-Deploy Regression] Varnish Cache Backend: email (varnish)

Following the latest release window, canary verification caught a regression on **Varnish Cache Backend: email (varnish)** (`AS303`).

- **Host / File:** `/etc/varnish/vcl.d/email.vcl`
- **Expected baseline:** **`8803`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/varnish/vcl.d/email.vcl` without replacing the entire file with a stub.
- Restore **`8803`** and confirm the configuration parses cleanly.
