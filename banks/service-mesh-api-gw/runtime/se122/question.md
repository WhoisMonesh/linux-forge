# [Post-Deploy Regression] Istio mTLS PeerAuth: map (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: map (mtls)** (`SE122`).

- **Host / File:** `/opt/mesh/mtls/pa-map.yaml`
- **Expected baseline:** **`name: map-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-map.yaml` without replacing the entire file with a stub.
- Restore **`name: map-strict`** and confirm the configuration parses cleanly.
