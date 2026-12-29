# [Post-Deploy Regression] Istio mTLS PeerAuth: iam (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: iam (mtls)** (`SE112`).

- **Host / File:** `/opt/mesh/mtls/pa-iam.yaml`
- **Expected baseline:** **`name: iam-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-iam.yaml` without replacing the entire file with a stub.
- Restore **`name: iam-strict`** and confirm the configuration parses cleanly.
