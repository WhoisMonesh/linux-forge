# [On-Call Handoff] GCP IAM Role Binding Spec for legacy

Previous on-call escalated **GCP IAM Role Binding Spec for legacy** (`CL163`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/gcp/iam/legacy.yaml`
- **Goal:** Ensure **`serviceAccount:legacy@prod-proj.iam.gserviceaccount.com`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/gcp/iam/legacy.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
