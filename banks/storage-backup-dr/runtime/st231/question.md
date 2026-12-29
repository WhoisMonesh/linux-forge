# [Post-Deploy Regression] Samba Share Block: grpc (smb)

Following the latest release window, canary verification caught a regression on **Samba Share Block: grpc (smb)** (`ST231`).

- **Host / File:** `/etc/samba/conf.d/grpc.conf`
- **Expected baseline:** **`path = /srv/smb/grpc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/samba/conf.d/grpc.conf` without replacing the entire file with a stub.
- Restore **`path = /srv/smb/grpc`** and confirm the configuration parses cleanly.
