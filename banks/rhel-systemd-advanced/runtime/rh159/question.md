# [Post-Deploy Regression] Systemd .slice Cgroup: fed (slice)

Following the latest release window, canary verification caught a regression on **Systemd .slice Cgroup: fed (slice)** (`RH159`).

- **Host / File:** `/etc/systemd/system/app-fed.slice`
- **Expected baseline:** **`Description=Slice fed`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/app-fed.slice` without replacing the entire file with a stub.
- Restore **`Description=Slice fed`** and confirm the configuration parses cleanly.
