# [Post-Deploy Regression] udev Device Rule: crm (udev)

Following the latest release window, canary verification caught a regression on **udev Device Rule: crm (udev)** (`RH273`).

- **Host / File:** `/etc/udev/rules.d/99-crm.rules`
- **Expected baseline:** **`ID_SERIAL}=="crm"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/udev/rules.d/99-crm.rules` without replacing the entire file with a stub.
- Restore **`ID_SERIAL}=="crm"`** and confirm the configuration parses cleanly.
