# [Post-Deploy Regression] udev Device Rule: evt (udev)

Following the latest release window, canary verification caught a regression on **udev Device Rule: evt (udev)** (`RH281`).

- **Host / File:** `/etc/udev/rules.d/99-evt.rules`
- **Expected baseline:** **`ID_SERIAL}=="evt"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/udev/rules.d/99-evt.rules` without replacing the entire file with a stub.
- Restore **`ID_SERIAL}=="evt"`** and confirm the configuration parses cleanly.
