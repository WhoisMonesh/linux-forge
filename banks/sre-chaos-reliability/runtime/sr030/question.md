# [On-Call Handoff] PodChaos Experiment: docs (chaos)

Previous on-call escalated **PodChaos Experiment: docs (chaos)** (`SR030`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/chaos/pod/docs.yaml`
- **Goal:** Ensure **`name: kill-docs`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/chaos/pod/docs.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
