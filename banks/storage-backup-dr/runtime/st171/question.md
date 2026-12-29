# [Post-Deploy Regression] NFS Export Definition: ha (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: ha (nfs)** (`ST171`).

- **Host / File:** `/etc/exports.d/ha.exports`
- **Expected baseline:** **`/srv/nfs/ha`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/ha.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/ha`** and confirm the configuration parses cleanly.
