# [Post-Deploy Regression] Loki Log Shipper Pipeline: backup-logs

Following the latest release window, canary verification caught a regression on **Loki Log Shipper Pipeline: backup-logs** (`O043`).

- **Host / File:** `/opt/logging/backup-logs.yml`
- **Expected baseline:** **`name: backup-logs`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/logging/backup-logs.yml` without replacing the entire file with a stub.
- Restore **`name: backup-logs`** and confirm the configuration parses cleanly.
