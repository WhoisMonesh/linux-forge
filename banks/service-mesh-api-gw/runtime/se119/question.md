# [Post-Deploy Regression] Istio mTLS PeerAuth: kiosk (mtls)

Following the latest release window, canary verification caught a regression on **Istio mTLS PeerAuth: kiosk (mtls)** (`SE119`).

- **Host / File:** `/opt/mesh/mtls/pa-kiosk.yaml`
- **Expected baseline:** **`name: kiosk-strict`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/mesh/mtls/pa-kiosk.yaml` without replacing the entire file with a stub.
- Restore **`name: kiosk-strict`** and confirm the configuration parses cleanly.
