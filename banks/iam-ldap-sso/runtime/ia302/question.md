# [Post-Deploy Regression] PAM Policy Drop-In: inv (pam)

Following the latest release window, canary verification caught a regression on **PAM Policy Drop-In: inv (pam)** (`IA302`).

- **Host / File:** `/etc/pam.d/custom-inv`
- **Expected baseline:** **`service: inv`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/pam.d/custom-inv` without replacing the entire file with a stub.
- Restore **`service: inv`** and confirm the configuration parses cleanly.
