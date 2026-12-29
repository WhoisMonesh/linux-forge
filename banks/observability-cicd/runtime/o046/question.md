# [Post-Deploy Regression] GitHub Actions Workflow: go-test-build

Following the latest release window, canary verification caught a regression on **GitHub Actions Workflow: go-test-build** (`O046`).

- **Host / File:** `/opt/cicd/.github/workflows/go-test-build.yml`
- **Expected baseline:** **`name: go-test-build`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cicd/.github/workflows/go-test-build.yml` without replacing the entire file with a stub.
- Restore **`name: go-test-build`** and confirm the configuration parses cleanly.
