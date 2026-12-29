# [Post-Deploy Regression] PAM Policy Drop-In: db (pam)

Following the latest release window, canary verification caught a regression on **PAM Policy Drop-In: db (pam)** (`IA276`).

- **Host / File:** `/etc/pam.d/custom-db`
- **Expected baseline:** **`service: db`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/pam.d/custom-db` without replacing the entire file with a stub.
- Restore **`service: db`** and confirm the configuration parses cleanly.
