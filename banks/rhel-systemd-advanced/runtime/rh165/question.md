# [Post-Deploy Regression] Systemd .slice Cgroup: fw (slice)

Following the latest release window, canary verification caught a regression on **Systemd .slice Cgroup: fw (slice)** (`RH165`).

- **Host / File:** `/etc/systemd/system/app-fw.slice`
- **Expected baseline:** **`Description=Slice fw`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/app-fw.slice` without replacing the entire file with a stub.
- Restore **`Description=Slice fw`** and confirm the configuration parses cleanly.
