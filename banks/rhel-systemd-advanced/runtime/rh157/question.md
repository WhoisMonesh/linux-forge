# [Post-Deploy Regression] Systemd .slice Cgroup: evt (slice)

Following the latest release window, canary verification caught a regression on **Systemd .slice Cgroup: evt (slice)** (`RH157`).

- **Host / File:** `/etc/systemd/system/app-evt.slice`
- **Expected baseline:** **`Description=Slice evt`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/app-evt.slice` without replacing the entire file with a stub.
- Restore **`Description=Slice evt`** and confirm the configuration parses cleanly.
