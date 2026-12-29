# [Post-Deploy Regression] NFS Export Definition: grpc (nfs)

Following the latest release window, canary verification caught a regression on **NFS Export Definition: grpc (nfs)** (`ST169`).

- **Host / File:** `/etc/exports.d/grpc.exports`
- **Expected baseline:** **`/srv/nfs/grpc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/exports.d/grpc.exports` without replacing the entire file with a stub.
- Restore **`/srv/nfs/grpc`** and confirm the configuration parses cleanly.
