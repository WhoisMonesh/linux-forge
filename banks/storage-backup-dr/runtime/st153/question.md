# [Post-Deploy Regression] NFS Export Definition: dns (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: dns (nfs)** (`ST153`).

- **Host / File:** `/etc/exports.d/dns.exports`
- **Expected baseline:** **`/srv/nfs/dns`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/dns.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/dns`** and confirm the configuration parses cleanly.
