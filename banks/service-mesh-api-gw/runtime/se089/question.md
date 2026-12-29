# [Post-Deploy Regression] Istio mTLS PeerAuth: data (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: data (mtls)** (`SE089`).

- **Host / File:** `/opt/mesh/mtls/pa-data.yaml`
- **Expected baseline:** **`name: data-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-data.yaml` without replacing the entire file with a stub.
- Restore **`name: data-strict`** and confirm the configuration parses cleanly.
