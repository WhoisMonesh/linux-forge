# [Staging Promotion Blocker] Helm Chart Metadata: runner-chart

Release automation paused promotion for **Helm Chart Metadata: runner-chart** (`C098`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/helm/runner-chart/Chart.yaml`
- **Validation check:** Expects **`name: runner-chart`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/helm/runner-chart/Chart.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
