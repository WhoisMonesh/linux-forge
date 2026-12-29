# [On-Call Handoff] Kong Declarative Route: job (kong)

Previous on-call escalated **Kong Declarative Route: job (kong)** (`SE241`) after overnight drift alerts fired repeatedly.

- **Config location:** `/etc/kong/routes/job.yaml`
- **Goal:** Ensure **`name: job-svc`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/etc/kong/routes/job.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
