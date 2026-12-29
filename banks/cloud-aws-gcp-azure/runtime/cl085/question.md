# [Staging Promotion Blocker] AWS S3 Lifecycle Policy for falcon-logs

Release automation paused promotion for **AWS S3 Lifecycle Policy for falcon-logs** (`CL085`) due to a configuration mismatch.

- **Blocked artifact:** `/opt/cloud/aws/s3/falcon-lifecycle.json`
- **Validation check:** Expects **`expire-falcon`** to be present and active.

**Acceptance Criteria:**
- Fix the misconfigured line inside `/opt/cloud/aws/s3/falcon-lifecycle.json` in place.
- Re-verify the updated file contents and ensure no stale value remains.
