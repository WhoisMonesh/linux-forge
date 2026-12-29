# [Post-Deploy Regression] udev Device Rule: ing (udev)

Following the latest release window, canary verification caught a regression on **udev Device Rule: ing (udev)** (`RH301`).

- **Host / File:** `/etc/udev/rules.d/99-ing.rules`
- **Expected baseline:** **`ID_SERIAL}=="ing"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/udev/rules.d/99-ing.rules` without replacing the entire file with a stub.
- Restore **`ID_SERIAL}=="ing"`** and confirm the configuration parses cleanly.
