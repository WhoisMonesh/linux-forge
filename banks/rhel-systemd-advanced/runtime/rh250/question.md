# [Post-Deploy Regression] udev Device Rule: adm (udev)

Following the latest release window, canary verification caught a regression on **udev Device Rule: adm (udev)** (`RH250`).

- **Host / File:** `/etc/udev/rules.d/99-adm.rules`
- **Expected baseline:** **`ID_SERIAL}=="adm"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/udev/rules.d/99-adm.rules` without replacing the entire file with a stub.
- Restore **`ID_SERIAL}=="adm"`** and confirm the configuration parses cleanly.
