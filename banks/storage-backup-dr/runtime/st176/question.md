# [Post-Deploy Regression] NFS Export Definition: img (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: img (nfs)** (`ST176`).

- **Host / File:** `/etc/exports.d/img.exports`
- **Expected baseline:** **`/srv/nfs/img`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/img.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/img`** and confirm the configuration parses cleanly.
