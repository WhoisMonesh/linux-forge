# [Post-Deploy Regression] NFS Export Definition: iam (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: iam (nfs)** (`ST174`).

- **Host / File:** `/etc/exports.d/iam.exports`
- **Expected baseline:** **`/srv/nfs/iam`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/iam.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/iam`** and confirm the configuration parses cleanly.
