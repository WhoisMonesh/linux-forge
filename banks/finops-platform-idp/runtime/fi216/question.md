# [Post-Deploy Regression] Karpenter NodePool: docs (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: docs (karpenter)** (`FI216`).

- **Host / File:** `/opt/idp/karpenter/docs.yaml`
- **Expected baseline:** **`name: pool-docs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/docs.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-docs`** and confirm the configuration parses cleanly.
