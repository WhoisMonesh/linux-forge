# [On-Call Handoff] K8s ServiceAccount: ci-bot

Previous on-call escalated **K8s ServiceAccount: ci-bot** (`C075`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/k8s/serviceaccount-ci-bot.yaml`
- **Goal:** Ensure **`kind: ServiceAccount`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/k8s/serviceaccount-ci-bot.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
