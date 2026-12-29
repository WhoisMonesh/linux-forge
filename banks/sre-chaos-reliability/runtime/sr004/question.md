# [On-Call Handoff] PodChaos Experiment: api (chaos)

Previous on-call escalated **PodChaos Experiment: api (chaos)** (`SR004`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/chaos/pod/api.yaml`
- **Goal:** Ensure **`name: kill-api`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/chaos/pod/api.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
