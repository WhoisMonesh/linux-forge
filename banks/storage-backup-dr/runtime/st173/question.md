# [Post-Deploy Regression] NFS Export Definition: hr (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: hr (nfs)** (`ST173`).

- **Host / File:** `/etc/exports.d/hr.exports`
- **Expected baseline:** **`/srv/nfs/hr`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/hr.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/hr`** and confirm the configuration parses cleanly.
