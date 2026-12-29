# [Post-Deploy Regression] Systemd .slice Cgroup: auto (slice)

Following the latest release window, canary verification caught a regression on **Systemd .slice Cgroup: auto (slice)** (`RH132`).

- **Host / File:** `/etc/systemd/system/app-auto.slice`
- **Expected baseline:** **`Description=Slice auto`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/app-auto.slice` without replacing the entire file with a stub.
- Restore **`Description=Slice auto`** and confirm the configuration parses cleanly.
