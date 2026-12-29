# [Post-Deploy Regression] mdadm RAID Array Config: gql (mdadm)

Following the latest release window, canary verification caught a regression on **mdadm RAID Array Config: gql (mdadm)** (`ST106`).

- **Host / File:** `/etc/mdadm/conf.d/gql.conf`
- **Expected baseline:** **`/dev/md/gql`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/mdadm/conf.d/gql.conf` without replacing the entire file with a stub.
- Restore **`/dev/md/gql`** and confirm the configuration parses cleanly.
