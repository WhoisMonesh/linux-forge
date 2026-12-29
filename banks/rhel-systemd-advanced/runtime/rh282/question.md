# [Post-Deploy Regression] udev Device Rule: exp (udev)

Following the latest release window, canary verification caught a regression on **udev Device Rule: exp (udev)** (`RH282`).

- **Host / File:** `/etc/udev/rules.d/99-exp.rules`
- **Expected baseline:** **`ID_SERIAL}=="exp"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/udev/rules.d/99-exp.rules` without replacing the entire file with a stub.
- Restore **`ID_SERIAL}=="exp"`** and confirm the configuration parses cleanly.
