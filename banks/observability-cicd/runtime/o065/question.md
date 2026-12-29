# [Post-Deploy Regression] GitHub Actions Workflow: db-migration

Following the latest release window, canary verification caught a regression on **GitHub Actions Workflow: db-migration** (`O065`).

- **Host / File:** `/opt/cicd/.github/workflows/db-migration.yml`
- **Expected baseline:** **`name: db-migration`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cicd/.github/workflows/db-migration.yml` without replacing the entire file with a stub.
- Restore **`name: db-migration`** and confirm the configuration parses cleanly.
