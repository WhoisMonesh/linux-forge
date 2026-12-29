# [Post-Deploy Regression] Loki Log Shipper Pipeline: grpc-access

Following the latest release window, canary verification caught a regression on **Loki Log Shipper Pipeline: grpc-access** (`O040`).

- **Host / File:** `/opt/logging/grpc-access.yml`
- **Expected baseline:** **`name: grpc-access`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/logging/grpc-access.yml` without replacing the entire file with a stub.
- Restore **`name: grpc-access`** and confirm the configuration parses cleanly.
