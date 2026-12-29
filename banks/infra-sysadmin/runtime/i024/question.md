# [Post-Deploy Regression] Add fstab XFS Mount Entry #04

Following the latest release window, canary verification caught a regression on **Add fstab XFS Mount Entry #04** (`I024`).

- **Host / File:** `/etc/fstab.d/mount-04.conf`
- **Expected baseline:** **`/mnt/store-04`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/fstab.d/mount-04.conf` without replacing the entire file with a stub.
- Restore **`/mnt/store-04`** and confirm the configuration parses cleanly.
