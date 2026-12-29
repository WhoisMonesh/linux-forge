# [Post-Deploy Regression] Istio mTLS PeerAuth: core (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: core (mtls)** (`SE086`).

- **Host / File:** `/opt/mesh/mtls/pa-core.yaml`
- **Expected baseline:** **`name: core-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-core.yaml` without replacing the entire file with a stub.
- Restore **`name: core-strict`** and confirm the configuration parses cleanly.
