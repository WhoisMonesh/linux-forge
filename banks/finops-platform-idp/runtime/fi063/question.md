# [On-Call Handoff] Crossplane Resource Claim: acct (xplane)

Previous on-call escalated **Crossplane Resource Claim: acct (xplane)** (`FI063`) after overnight drift alerts fired repeatedly.

- **Config location:** `/opt/idp/crossplane/acct.yaml`
- **Goal:** Ensure **`name: acct-db`** is properly configured and the stale setting is gone.

**Acceptance Criteria:**
- Review the existing contents of `/opt/idp/crossplane/acct.yaml` before editing.
- Patch only the broken directive, preserve full file structure, and verify before grading.
