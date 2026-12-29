# [Post-Deploy Regression] NFS Export Definition: boot (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: boot (nfs)** (`ST137`).

- **Host / File:** `/etc/exports.d/boot.exports`
- **Expected baseline:** **`/srv/nfs/boot`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/boot.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/boot`** and confirm the configuration parses cleanly.
