# [Staging Promotion Blocker] Helm Chart Metadata: keycloak-chart

Release automation paused promotion for **Helm Chart Metadata: keycloak-chart** (`C095`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/helm/keycloak-chart/Chart.yaml`
- **Validation check:** Expects **`name: keycloak-chart`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/helm/keycloak-chart/Chart.yaml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
