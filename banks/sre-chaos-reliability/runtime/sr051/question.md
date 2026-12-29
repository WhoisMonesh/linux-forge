# [On-Call Handoff] PodChaos Experiment: idx (chaos)

Previous on-call escalated **PodChaos Experiment: idx (chaos)** (`SR051`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/chaos/pod/idx.yaml`
- **Goal:** Ensure **`name: kill-idx`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/chaos/pod/idx.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
