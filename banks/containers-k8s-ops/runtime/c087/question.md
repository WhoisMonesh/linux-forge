# [Staging Promotion Blocker] Helm Chart Metadata: logging-chart

Release automation paused promotion for **Helm Chart Metadata: logging-chart** (`C087`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/helm/logging-chart/Chart.yaml`
- **Validation check:** Expects **`name: logging-chart`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/helm/logging-chart/Chart.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
