# [Post-Deploy Regression] NFS Export Definition: key (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: key (nfs)** (`ST180`).

- **Host / File:** `/etc/exports.d/key.exports`
- **Expected baseline:** **`/srv/nfs/key`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/key.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/key`** and confirm the configuration parses cleanly.
