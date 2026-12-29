# [On-Call Handoff] PodChaos Experiment: fin (chaos)

Previous on-call escalated **PodChaos Experiment: fin (chaos)** (`SR037`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/chaos/pod/fin.yaml`
- **Goal:** Ensure **`name: kill-fin`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/chaos/pod/fin.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
