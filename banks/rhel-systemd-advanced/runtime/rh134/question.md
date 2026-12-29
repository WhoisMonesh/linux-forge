# [Post-Deploy Regression] Systemd .slice Cgroup: batch (slice)

Following the latest release window, canary verification caught a regression on **Systemd .slice Cgroup: batch (slice)** (`RH134`).

- **Host / File:** `/etc/systemd/system/app-batch.slice`
- **Expected baseline:** **`Description=Slice batch`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/etc/systemd/system/app-batch.slice` without replacing the entire file with a stub.
- Restore **`Description=Slice batch`** and confirm the configuration parses cleanly.
