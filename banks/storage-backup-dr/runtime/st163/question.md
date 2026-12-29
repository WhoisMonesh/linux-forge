# [Post-Deploy Regression] NFS Export Definition: flow (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: flow (nfs)** (`ST163`).

- **Host / File:** `/etc/exports.d/flow.exports`
- **Expected baseline:** **`/srv/nfs/flow`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/flow.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/flow`** and confirm the configuration parses cleanly.
