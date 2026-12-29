# [Post-Deploy Regression] udev Device Rule: docs (udev)

Following the latest release window, canary verification caught a regression on **udev Device Rule: docs (udev)** (`RH278`).

- **Host / File:** `/etc/udev/rules.d/99-docs.rules`
- **Expected baseline:** **`ID_SERIAL}=="docs"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/udev/rules.d/99-docs.rules` without replacing the entire file with a stub.
- Restore **`ID_SERIAL}=="docs"`** and confirm the configuration parses cleanly.
