# [On-Call Handoff] AWS S3 Lifecycle Policy for nimbus-logs

Previous on-call escalated **AWS S3 Lifecycle Policy for nimbus-logs** (`CL112`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/aws/s3/nimbus-lifecycle.json`
- **Goal:** Ensure **`expire-nimbus`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/aws/s3/nimbus-lifecycle.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
