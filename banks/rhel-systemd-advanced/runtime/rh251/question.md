# [Post-Deploy Regression] udev Device Rule: alert (udev)

Following the latest release window, canary verification caught a regression on **udev Device Rule: alert (udev)** (`RH251`).

- **Host / File:** `/etc/udev/rules.d/99-alert.rules`
- **Expected baseline:** **`ID_SERIAL}=="alert"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/udev/rules.d/99-alert.rules` without replacing the entire file with a stub.
- Restore **`ID_SERIAL}=="alert"`** and confirm the configuration parses cleanly.
