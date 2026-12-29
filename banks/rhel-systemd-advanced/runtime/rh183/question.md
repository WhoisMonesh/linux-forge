# [Post-Deploy Regression] Systemd .slice Cgroup: mail (slice)

Following the latest release window, canary verification caught a regression on **Systemd .slice Cgroup: mail (slice)** (`RH183`).

- **Host / File:** `/etc/systemd/system/app-mail.slice`
- **Expected baseline:** **`Description=Slice mail`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/app-mail.slice` without replacing the entire file with a stub.
- Restore **`Description=Slice mail`** and confirm the configuration parses cleanly.
