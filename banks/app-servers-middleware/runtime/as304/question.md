# [Post-Deploy Regression] Varnish Cache Backend: erp (varnish)

Following the latest release window, canary verification caught a regression on **Varnish Cache Backend: erp (varnish)** (`AS304`).

- **Host / File:** `/etc/varnish/vcl.d/erp.vcl`
- **Expected baseline:** **`8804`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/varnish/vcl.d/erp.vcl` without replacing the entire file with a stub.
- Restore **`8804`** and confirm the configuration parses cleanly.
