# [Staging Promotion Blocker] GitHub Actions Workflow: perf-k6

Release automation paused promotion for **GitHub Actions Workflow: perf-k6** (`O062`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cicd/.github/workflows/perf-k6.yml`
- **Validation check:** Expects **`name: perf-k6`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cicd/.github/workflows/perf-k6.yml` in place.
- Re-verify the updated file contents and ensure no stale value remains.
