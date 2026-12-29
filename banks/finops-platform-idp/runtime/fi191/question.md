# [Post-Deploy Regression] Karpenter NodePool: app (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: app (karpenter)** (`FI191`).

- **Host / File:** `/opt/idp/karpenter/app.yaml`
- **Expected baseline:** **`name: pool-app`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/app.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-app`** and confirm the configuration parses cleanly.
