# [Post-Deploy Regression] udev Device Rule: mesh (udev)

Following the latest release window, canary verification caught a regression on **udev Device Rule: mesh (udev)** (`RH309`).

- **Host / File:** `/etc/udev/rules.d/99-mesh.rules`
- **Expected baseline:** **`ID_SERIAL}=="mesh"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/udev/rules.d/99-mesh.rules` without replacing the entire file with a stub.
- Restore **`ID_SERIAL}=="mesh"`** and confirm the configuration parses cleanly.
