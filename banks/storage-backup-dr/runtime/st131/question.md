# [Post-Deploy Regression] NFS Export Definition: auth (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: auth (nfs)** (`ST131`).

- **Host / File:** `/etc/exports.d/auth.exports`
- **Expected baseline:** **`/srv/nfs/auth`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/auth.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/auth`** and confirm the configuration parses cleanly.
