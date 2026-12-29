# [Post-Deploy Regression] ZFS Dataset Policy: dns (zfs)

Following the latest release window, canary verification caught a regression on **ZFS Dataset Policy: dns (zfs)** (`ST029`).

- **Host / File:** `/etc/zfs/conf.d/dns.conf`
- **Expected baseline:** **`tank/dns`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/zfs/conf.d/dns.conf` without replacing the entire file with a stub.
- Restore **`tank/dns`** and confirm the configuration parses cleanly.
