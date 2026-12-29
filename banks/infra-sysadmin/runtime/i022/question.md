# [Post-Deploy Regression] Add fstab XFS Mount Entry #02

Following the latest release window, canary verification caught a regression on **Add fstab XFS Mount Entry #02** (`I022`).

- **Host / File:** `/etc/fstab.d/mount-02.conf`
- **Expected baseline:** **`/mnt/store-02`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/fstab.d/mount-02.conf` without replacing the entire file with a stub.
- Restore **`/mnt/store-02`** and confirm the configuration parses cleanly.
