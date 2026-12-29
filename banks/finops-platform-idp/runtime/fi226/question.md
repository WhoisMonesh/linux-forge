# [Post-Deploy Regression] Karpenter NodePool: form (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: form (karpenter)** (`FI226`).

- **Host / File:** `/opt/idp/karpenter/form.yaml`
- **Expected baseline:** **`name: pool-form`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/form.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-form`** and confirm the configuration parses cleanly.
