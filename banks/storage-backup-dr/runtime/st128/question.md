# [Post-Deploy Regression] NFS Export Definition: api (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: api (nfs)** (`ST128`).

- **Host / File:** `/etc/exports.d/api.exports`
- **Expected baseline:** **`/srv/nfs/api`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/api.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/api`** and confirm the configuration parses cleanly.
