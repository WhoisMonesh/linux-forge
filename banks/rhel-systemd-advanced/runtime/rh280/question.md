# [Post-Deploy Regression] udev Device Rule: etl (udev)

Following the latest release window, canary verification caught a regression on **udev Device Rule: etl (udev)** (`RH280`).

- **Host / File:** `/etc/udev/rules.d/99-etl.rules`
- **Expected baseline:** **`ID_SERIAL}=="etl"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/udev/rules.d/99-etl.rules` without replacing the entire file with a stub.
- Restore **`ID_SERIAL}=="etl"`** and confirm the configuration parses cleanly.
