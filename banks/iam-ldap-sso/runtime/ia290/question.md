# [Post-Deploy Regression] PAM Policy Drop-In: geo (pam)

Following the latest release window, canary verification caught a regression on **PAM Policy Drop-In: geo (pam)** (`IA290`).

- **Host / File:** `/etc/pam.d/custom-geo`
- **Expected baseline:** **`service: geo`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/pam.d/custom-geo` without replacing the entire file with a stub.
- Restore **`service: geo`** and confirm the configuration parses cleanly.
