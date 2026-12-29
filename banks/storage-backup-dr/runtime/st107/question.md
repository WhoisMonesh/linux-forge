# [Post-Deploy Regression] mdadm RAID Array Config: grpc (mdadm)

Following the latest release window, canary verification caught a regression on **mdadm RAID Array Config: grpc (mdadm)** (`ST107`).

- **Host / File:** `/etc/mdadm/conf.d/grpc.conf`
- **Expected baseline:** **`/dev/md/grpc`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mdadm/conf.d/grpc.conf` without replacing the entire file with a stub.
- Restore **`/dev/md/grpc`** and confirm the configuration parses cleanly.
