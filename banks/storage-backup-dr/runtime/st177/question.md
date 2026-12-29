# [Post-Deploy Regression] NFS Export Definition: ing (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: ing (nfs)** (`ST177`).

- **Host / File:** `/etc/exports.d/ing.exports`
- **Expected baseline:** **`/srv/nfs/ing`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/ing.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/ing`** and confirm the configuration parses cleanly.
