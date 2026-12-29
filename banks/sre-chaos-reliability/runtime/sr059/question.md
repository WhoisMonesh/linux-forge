# [On-Call Handoff] PodChaos Experiment: mail (chaos)

Previous on-call escalated **PodChaos Experiment: mail (chaos)** (`SR059`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/chaos/pod/mail.yaml`
- **Goal:** Ensure **`name: kill-mail`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/chaos/pod/mail.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
