# [On-Call Handoff] KEDA ScaledObject: boot (keda)

Previous on-call escalated **KEDA ScaledObject: boot (keda)** (`FI137`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/keda/boot.yaml`
- **Goal:** Ensure **`name: boot-scale`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/keda/boot.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
