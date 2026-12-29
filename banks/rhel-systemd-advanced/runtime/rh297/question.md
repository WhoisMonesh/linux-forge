# [Post-Deploy Regression] udev Device Rule: hr (udev)

Following the latest release window, canary verification caught a regression on **udev Device Rule: hr (udev)** (`RH297`).

- **Host / File:** `/etc/udev/rules.d/99-hr.rules`
- **Expected baseline:** **`ID_SERIAL}=="hr"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/udev/rules.d/99-hr.rules` without replacing the entire file with a stub.
- Restore **`ID_SERIAL}=="hr"`** and confirm the configuration parses cleanly.
