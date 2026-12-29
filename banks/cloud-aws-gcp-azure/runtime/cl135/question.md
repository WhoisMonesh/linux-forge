# [On-Call Handoff] GCP IAM Role Binding Spec for cipher

Previous on-call escalated **GCP IAM Role Binding Spec for cipher** (`CL135`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/cloud/gcp/iam/cipher.yaml`
- **Goal:** Ensure **`serviceAccount:cipher@prod-proj.iam.gserviceaccount.com`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/cloud/gcp/iam/cipher.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
