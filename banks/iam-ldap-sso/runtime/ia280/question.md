# [Post-Deploy Regression] PAM Policy Drop-In: etl (pam)

Following the latest release window, canary verification caught a regression on **PAM Policy Drop-In: etl (pam)** (`IA280`).

- **Host / File:** `/etc/pam.d/custom-etl`
- **Expected baseline:** **`service: etl`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/pam.d/custom-etl` without replacing the entire file with a stub.
- Restore **`service: etl`** and confirm the configuration parses cleanly.
