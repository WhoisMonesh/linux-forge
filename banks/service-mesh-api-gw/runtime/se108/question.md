# [Post-Deploy Regression] Istio mTLS PeerAuth: gw (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: gw (mtls)** (`SE108`).

- **Host / File:** `/opt/mesh/mtls/pa-gw.yaml`
- **Expected baseline:** **`name: gw-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-gw.yaml` without replacing the entire file with a stub.
- Restore **`name: gw-strict`** and confirm the configuration parses cleanly.
