# [Post-Deploy Regression] PAM Policy Drop-In: hr (pam)

Following the latest release window, canary verification caught a regression on **PAM Policy Drop-In: hr (pam)** (`IA297`).

- **Host / File:** `/etc/pam.d/custom-hr`
- **Expected baseline:** **`service: hr`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/pam.d/custom-hr` without replacing the entire file with a stub.
- Restore **`service: hr`** and confirm the configuration parses cleanly.
