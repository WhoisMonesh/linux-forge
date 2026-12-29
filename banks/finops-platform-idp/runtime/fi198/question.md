# [Post-Deploy Regression] Karpenter NodePool: blob (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: blob (karpenter)** (`FI198`).

- **Host / File:** `/opt/idp/karpenter/blob.yaml`
- **Expected baseline:** **`name: pool-blob`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/blob.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-blob`** and confirm the configuration parses cleanly.
