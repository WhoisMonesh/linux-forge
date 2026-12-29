# [Post-Deploy Regression] GitHub Actions Workflow: node-lint-build

Following the latest release window, canary verification caught a regression on **GitHub Actions Workflow: node-lint-build** (`O047`).

- **Host / File:** `/opt/cicd/.github/workflows/node-lint-build.yml`
- **Expected baseline:** **`name: node-lint-build`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cicd/.github/workflows/node-lint-build.yml` without replacing the entire file with a stub.
- Restore **`name: node-lint-build`** and confirm the configuration parses cleanly.
