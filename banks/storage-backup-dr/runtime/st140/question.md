# [Post-Deploy Regression] NFS Export Definition: calc (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: calc (nfs)** (`ST140`).

- **Host / File:** `/etc/exports.d/calc.exports`
- **Expected baseline:** **`/srv/nfs/calc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/calc.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/calc`** and confirm the configuration parses cleanly.
