# [Post-Deploy Regression] Istio mTLS PeerAuth: key (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: key (mtls)** (`SE118`).

- **Host / File:** `/opt/mesh/mtls/pa-key.yaml`
- **Expected baseline:** **`name: key-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-key.yaml` without replacing the entire file with a stub.
- Restore **`name: key-strict`** and confirm the configuration parses cleanly.
