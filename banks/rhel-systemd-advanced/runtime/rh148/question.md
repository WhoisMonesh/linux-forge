# [Post-Deploy Regression] Systemd .slice Cgroup: core (slice)

Following the latest release window, canary verification caught a regression on **Systemd .slice Cgroup: core (slice)** (`RH148`).

- **Host / File:** `/etc/systemd/system/app-core.slice`
- **Expected baseline:** **`Description=Slice core`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/app-core.slice` without replacing the entire file with a stub.
- Restore **`Description=Slice core`** and confirm the configuration parses cleanly.
