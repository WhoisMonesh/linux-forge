# [Post-Deploy Regression] Systemd .slice Cgroup: inv (slice)

Following the latest release window, canary verification caught a regression on **Systemd .slice Cgroup: inv (slice)** (`RH178`).

- **Host / File:** `/etc/systemd/system/app-inv.slice`
- **Expected baseline:** **`Description=Slice inv`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/app-inv.slice` without replacing the entire file with a stub.
- Restore **`Description=Slice inv`** and confirm the configuration parses cleanly.
