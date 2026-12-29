# [Staging Promotion Blocker] Helm Chart Metadata: kafka-chart

Release automation paused promotion for **Helm Chart Metadata: kafka-chart** (`C093`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/helm/kafka-chart/Chart.yaml`
- **Validation check:** Expects **`name: kafka-chart`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/helm/kafka-chart/Chart.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
