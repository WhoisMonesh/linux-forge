# [Post-Deploy Regression] Karpenter NodePool: mail (karpenter)

Following the latest release window, canary verification caught a regression on **Karpenter NodePool: mail (karpenter)** (`FI245`).

- **Host / File:** `/opt/idp/karpenter/mail.yaml`
- **Expected baseline:** **`name: pool-mail`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/idp/karpenter/mail.yaml` without replacing the entire file with a stub.
- Restore **`name: pool-mail`** and confirm the configuration parses cleanly.
