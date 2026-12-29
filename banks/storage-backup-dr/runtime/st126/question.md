# [Post-Deploy Regression] NFS Export Definition: adm (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: adm (nfs)** (`ST126`).

- **Host / File:** `/etc/exports.d/adm.exports`
- **Expected baseline:** **`/srv/nfs/adm`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/adm.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/adm`** and confirm the configuration parses cleanly.
