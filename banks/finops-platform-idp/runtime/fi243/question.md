# [Post-Deploy Regression] Karpenter NodePool: kiosk (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: kiosk (karpenter)** (`FI243`).

- **Host / File:** `/opt/idp/karpenter/kiosk.yaml`
- **Expected baseline:** **`name: pool-kiosk`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/kiosk.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-kiosk`** and confirm the configuration parses cleanly.
