# [On-Call Handoff] AWS S3 Lifecycle Policy for omega-logs

Previous on-call escalated **AWS S3 Lifecycle Policy for omega-logs** (`CL068`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/aws/s3/omega-lifecycle.json`
- **Goal:** Ensure **`expire-omega`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/aws/s3/omega-lifecycle.json` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
