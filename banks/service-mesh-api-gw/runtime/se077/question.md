# [Post-Deploy Regression] Istio mTLS PeerAuth: cache (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: cache (mtls)** (`SE077`).

- **Host / File:** `/opt/mesh/mtls/pa-cache.yaml`
- **Expected baseline:** **`name: cache-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-cache.yaml` without replacing the entire file with a stub.
- Restore **`name: cache-strict`** and confirm the configuration parses cleanly.
