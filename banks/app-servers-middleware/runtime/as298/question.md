# [Post-Deploy Regression] Varnish Cache Backend: crm (varnish)

Following the latest release window, canary verification caught a regression on **Varnish Cache Backend: crm (varnish)** (`AS298`).

- **Host / File:** `/etc/varnish/vcl.d/crm.vcl`
- **Expected baseline:** **`8798`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/varnish/vcl.d/crm.vcl` without replacing the entire file with a stub.
- Restore **`8798`** and confirm the configuration parses cleanly.
