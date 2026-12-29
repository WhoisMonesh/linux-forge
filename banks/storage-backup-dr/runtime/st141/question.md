# [Post-Deploy Regression] NFS Export Definition: cart (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: cart (nfs)** (`ST141`).

- **Host / File:** `/etc/exports.d/cart.exports`
- **Expected baseline:** **`/srv/nfs/cart`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/cart.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/cart`** and confirm the configuration parses cleanly.
