# [Post-Deploy Regression] Loki Log Shipper Pipeline: cdn-edge

Following the latest release window, canary verification caught a regression on **Loki Log Shipper Pipeline: cdn-edge** (`O038`).

- **Host / File:** `/opt/logging/cdn-edge.yml`
- **Expected baseline:** **`name: cdn-edge`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/logging/cdn-edge.yml` without replacing the entire file with a stub.
- Restore **`name: cdn-edge`** and confirm the configuration parses cleanly.
