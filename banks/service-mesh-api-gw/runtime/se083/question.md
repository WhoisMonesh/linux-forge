# [Post-Deploy Regression] Istio mTLS PeerAuth: ci (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: ci (mtls)** (`SE083`).

- **Host / File:** `/opt/mesh/mtls/pa-ci.yaml`
- **Expected baseline:** **`name: ci-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-ci.yaml` without replacing the entire file with a stub.
- Restore **`name: ci-strict`** and confirm the configuration parses cleanly.
