# [Post-Deploy Regression] PAM Policy Drop-In: kiosk (pam)

Following the latest release window, canary verification caught a regression on **PAM Policy Drop-In: kiosk (pam)** (`IA305`).

- **Host / File:** `/etc/pam.d/custom-kiosk`
- **Expected baseline:** **`service: kiosk`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/pam.d/custom-kiosk` without replacing the entire file with a stub.
- Restore **`service: kiosk`** and confirm the configuration parses cleanly.
