# [Post-Deploy Regression] On-Call Incident Runbook: chat (runbook)

Following the latest release window, canary verification caught a regression on **On-Call Incident Runbook: chat (runbook)** (`SR206`).

- **Host / File:** `/opt/sre/runbooks/chat.md`
- **Expected baseline:** **`Runbook: chat`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/sre/runbooks/chat.md` without replacing the entire file with a stub.
- Restore **`Runbook: chat`** and confirm the configuration parses cleanly.
