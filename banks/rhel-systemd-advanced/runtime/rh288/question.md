# [Post-Deploy Regression] udev Device Rule: form (udev)

Following the latest release window, canary verification caught a regression on **udev Device Rule: form (udev)** (`RH288`).

- **Host / File:** `/etc/udev/rules.d/99-form.rules`
- **Expected baseline:** **`ID_SERIAL}=="form"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/udev/rules.d/99-form.rules` without replacing the entire file with a stub.
- Restore **`ID_SERIAL}=="form"`** and confirm the configuration parses cleanly.
