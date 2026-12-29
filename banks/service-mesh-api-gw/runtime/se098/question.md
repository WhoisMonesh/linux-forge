# [Post-Deploy Regression] Istio mTLS PeerAuth: file (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: file (mtls)** (`SE098`).

- **Host / File:** `/opt/mesh/mtls/pa-file.yaml`
- **Expected baseline:** **`name: file-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-file.yaml` without replacing the entire file with a stub.
- Restore **`name: file-strict`** and confirm the configuration parses cleanly.
