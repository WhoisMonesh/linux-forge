# [On-Call Handoff] AWS S3 Lifecycle Policy for node-logs

Previous on-call escalated **AWS S3 Lifecycle Policy for node-logs** (`CL113`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/aws/s3/node-lifecycle.json`
- **Goal:** Ensure **`expire-node`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/aws/s3/node-lifecycle.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
