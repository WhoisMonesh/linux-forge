# [Post-Deploy Regression] Varnish Cache Backend: grpc (varnish)

Following the latest release window, canary verification caught a regression on **Varnish Cache Backend: grpc (varnish)** (`AS317`).

- **Host / File:** `/etc/varnish/vcl.d/grpc.vcl`
- **Expected baseline:** **`8817`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/varnish/vcl.d/grpc.vcl` without replacing the entire file with a stub.
- Restore **`8817`** and confirm the configuration parses cleanly.
