# [Post-Deploy Regression] Systemd .slice Cgroup: key (slice)

Following the latest release window, canary verification caught a regression on **Systemd .slice Cgroup: key (slice)** (`RH180`).

- **Host / File:** `/etc/systemd/system/app-key.slice`
- **Expected baseline:** **`Description=Slice key`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/app-key.slice` without replacing the entire file with a stub.
- Restore **`Description=Slice key`** and confirm the configuration parses cleanly.
