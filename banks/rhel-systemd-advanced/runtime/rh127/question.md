# [Post-Deploy Regression] Systemd .slice Cgroup: alert (slice)

Following the latest release window, canary verification caught a regression on **Systemd .slice Cgroup: alert (slice)** (`RH127`).

- **Host / File:** `/etc/systemd/system/app-alert.slice`
- **Expected baseline:** **`Description=Slice alert`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/app-alert.slice` without replacing the entire file with a stub.
- Restore **`Description=Slice alert`** and confirm the configuration parses cleanly.
