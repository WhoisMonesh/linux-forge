# [Post-Deploy Regression] Istio mTLS PeerAuth: fw (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: fw (mtls)** (`SE103`).

- **Host / File:** `/opt/mesh/mtls/pa-fw.yaml`
- **Expected baseline:** **`name: fw-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-fw.yaml` without replacing the entire file with a stub.
- Restore **`name: fw-strict`** and confirm the configuration parses cleanly.
