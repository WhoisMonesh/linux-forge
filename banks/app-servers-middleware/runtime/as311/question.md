# [Post-Deploy Regression] Varnish Cache Backend: forms (varnish)

Following the latest release window, canary verification caught a regression on **Varnish Cache Backend: forms (varnish)** (`AS311`).

- **Host / File:** `/etc/varnish/vcl.d/forms.vcl`
- **Expected baseline:** **`8811`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/varnish/vcl.d/forms.vcl` without replacing the entire file with a stub.
- Restore **`8811`** and confirm the configuration parses cleanly.
