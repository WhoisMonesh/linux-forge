# [On-Call Handoff] AWS S3 Lifecycle Policy for peak-logs

Previous on-call escalated **AWS S3 Lifecycle Policy for peak-logs** (`CL120`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/aws/s3/peak-lifecycle.json`
- **Goal:** Ensure **`expire-peak`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/aws/s3/peak-lifecycle.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
