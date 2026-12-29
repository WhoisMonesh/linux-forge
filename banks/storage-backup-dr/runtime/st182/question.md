# [Post-Deploy Regression] NFS Export Definition: log (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: log (nfs)** (`ST182`).

- **Host / File:** `/etc/exports.d/log.exports`
- **Expected baseline:** **`/srv/nfs/log`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/log.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/log`** and confirm the configuration parses cleanly.
