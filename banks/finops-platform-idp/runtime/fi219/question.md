# [Post-Deploy Regression] Karpenter NodePool: evt (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: evt (karpenter)** (`FI219`).

- **Host / File:** `/opt/idp/karpenter/evt.yaml`
- **Expected baseline:** **`name: pool-evt`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/evt.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-evt`** and confirm the configuration parses cleanly.
