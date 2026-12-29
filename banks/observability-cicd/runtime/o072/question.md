# [Post-Deploy Regression] GitHub Actions Workflow: image-sign

Following the latest release window, canary verification caught a regression on **GitHub Actions Workflow: image-sign** (`O072`).

- **Host / File:** `/opt/cicd/.github/workflows/image-sign.yml`
- **Expected baseline:** **`name: image-sign`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/cicd/.github/workflows/image-sign.yml` without replacing the entire file with a stub.
- Restore **`name: image-sign`** and confirm the configuration parses cleanly.
