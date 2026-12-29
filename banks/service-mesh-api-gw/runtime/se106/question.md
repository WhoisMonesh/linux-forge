# [Post-Deploy Regression] Istio mTLS PeerAuth: gql (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: gql (mtls)** (`SE106`).

- **Host / File:** `/opt/mesh/mtls/pa-gql.yaml`
- **Expected baseline:** **`name: gql-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-gql.yaml` without replacing the entire file with a stub.
- Restore **`name: gql-strict`** and confirm the configuration parses cleanly.
